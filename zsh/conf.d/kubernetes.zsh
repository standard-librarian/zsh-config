# ~/.zsh/conf.d/kubernetes.zsh — kubectl aliases and helper functions

# ── Docs ───────────────────────────────────────────────────────────────────────

# ktldr — Browse tldr pages for all custom kubectl helpers (fzf + live preview)
alias ktldr='ls ~/.local/share/tldr/pages/common/k*.md \
  | xargs -I{} basename {} .md \
  | fzf --preview "tldr --render ~/.local/share/tldr/pages/common/{}.md" \
  | xargs -I{} tldr --render ~/.local/share/tldr/pages/common/{}.md'

# ── Context / namespace aliases ────────────────────────────────────────────────
alias k="kubectl"
alias k-whoami="kubectl config current-context"
alias kc-dev="export KUBECONFIG=~/.kube/dev-config"
alias kc-stg="export KUBECONFIG=~/.kube/stg-config"
alias kc-prod="export KUBECONFIG=~/.kube/prod-config"

# kc-ns — Switch the current context's active namespace
# Usage: kc-ns <namespace>
unalias kc-ns 2>/dev/null
kc-ns() {
    if [[ -z "$1" ]]; then
        echo "Usage: kc-ns <namespace>" >&2
        return 1
    fi
    kubectl config set-context --current --namespace "$1"
}

# ── Shared helper ──────────────────────────────────────────────────────────────

# _k8s_find <resource-type> <query>
# Prints the first matching resource name (e.g. "pod/my-app-abc"), or returns 1.
_k8s_find() {
    local type="$1" query="$2"
    local result
    result=$(kubectl get "$type" -o name | grep -e "$query" | head -n 1)
    [[ -n "$result" ]] && echo "$result" || return 1
}

# ── Pod helpers ────────────────────────────────────────────────────────────────

# kpod — Find and inspect a pod by name query
# Usage: kpod <query> [-n]
#   -n  Print pod name only (useful for scripting)
kpod() {
    local pod_query=""
    local name_only=false

    while [[ $# -gt 0 ]]; do
        case "$1" in
            -n) name_only=true; shift ;;
            *)
                [[ -z "$pod_query" ]] && pod_query="$1"
                shift
                ;;
        esac
    done

    if [[ -z "$pod_query" ]]; then
        echo "Usage: kpod <query> [-n]" >&2
        return 1
    fi

    local pod
    pod=$(_k8s_find pods "$pod_query") || { echo "No pod found matching: $pod_query" >&2; return 1; }
    local bare_name="${pod#pod/}"

    if $name_only; then
        echo "$bare_name"
    else
        kubectl get pod "$bare_name"
    fi
}

# kl — Tail logs for a pod matched by query
# Usage: kl <query> [-f] [-t N]
#   -f    Follow log output
#   -t N  Show last N lines (--tail=N)
kl() {
    local pod_query=""
    local args=()

    while [[ $# -gt 0 ]]; do
        case "$1" in
            -t) args+=("--tail=$2"); shift 2 ;;
            -*) args+=("$1"); shift ;;
            *)
                if [[ -z "$pod_query" ]]; then
                    pod_query="$1"
                else
                    args+=("$1")
                fi
                shift
                ;;
        esac
    done

    if [[ -z "$pod_query" ]]; then
        echo "Usage: kl <query> [-f] [-t N]" >&2
        return 1
    fi

    local pod
    pod=$(_k8s_find pods "$pod_query") || { echo "No pod found matching: $pod_query" >&2; return 1; }
    echo "Targeting: $pod"
    kubectl logs "$pod" "${args[@]}"
}

# kex — Exec into a pod matched by query
# Usage: kex <query> [cmd...]
#   cmd  Command to run (default: /bin/sh)
kex() {
    local pod_query="$1"
    shift

    if [[ -z "$pod_query" ]]; then
        echo "Usage: kex <query> [cmd...]" >&2
        return 1
    fi

    local cmd=("${@:-/bin/sh}")

    local pod
    pod=$(_k8s_find pods "$pod_query") || { echo "No pod found matching: $pod_query" >&2; return 1; }
    echo "Executing in: $pod"
    kubectl exec -it "$pod" -- "${cmd[@]}"
}

# kdesc — Describe a pod matched by query
# Usage: kdesc <query>
kdesc() {
    local pod_query="$1"

    if [[ -z "$pod_query" ]]; then
        echo "Usage: kdesc <query>" >&2
        return 1
    fi

    local pod
    pod=$(_k8s_find pods "$pod_query") || { echo "No pod found matching: $pod_query" >&2; return 1; }
    echo "Describing: $pod"
    kubectl describe "$pod"
}

# krm — Delete a pod matched by query
# Usage: krm <query>
krm() {
    local pod_query="$1"

    if [[ -z "$pod_query" ]]; then
        echo "Usage: krm <query>" >&2
        return 1
    fi

    local pod
    pod=$(_k8s_find pods "$pod_query") || { echo "No pod found matching: $pod_query" >&2; return 1; }
    echo "Deleting: $pod"
    kubectl delete "$pod"
}

# kpf — Port-forward to a pod matched by query
# Usage: kpf <query> <local_port:pod_port>
kpf() {
    local pod_query="$1"
    local ports="$2"

    if [[ -z "$pod_query" || -z "$ports" ]]; then
        echo "Usage: kpf <query> <local_port:pod_port>" >&2
        return 1
    fi

    local pod
    pod=$(_k8s_find pods "$pod_query") || { echo "No pod found matching: $pod_query" >&2; return 1; }
    echo "Port-forwarding $ports to $pod"
    kubectl port-forward "$pod" "$ports"
}

# ── ConfigMap helpers ──────────────────────────────────────────────────────────

# kcmv — View a ConfigMap matched by query as YAML
# Usage: kcmv <query>
kcmv() {
    local cm_query="$1"

    if [[ -z "$cm_query" ]]; then
        echo "Usage: kcmv <query>" >&2
        return 1
    fi

    local cm
    cm=$(_k8s_find cm "$cm_query") || { echo "No ConfigMap found matching: $cm_query" >&2; return 1; }
    echo "Viewing YAML for: $cm"
    echo "----------------------------------------"
    kubectl get "$cm" -o yaml
}

# kcme — Edit a ConfigMap matched by query
# Usage: kcme <query>
kcme() {
    local cm_query="$1"

    if [[ -z "$cm_query" ]]; then
        echo "Usage: kcme <query>" >&2
        return 1
    fi

    local cm
    cm=$(_k8s_find cm "$cm_query") || { echo "No ConfigMap found matching: $cm_query" >&2; return 1; }
    echo "Opening editor for: $cm"
    kubectl edit "$cm"
}

# kcmd — Describe a ConfigMap matched by query
# Usage: kcmd <query>
kcmd() {
    local cm_query="$1"

    if [[ -z "$cm_query" ]]; then
        echo "Usage: kcmd <query>" >&2
        return 1
    fi

    local cm
    cm=$(_k8s_find cm "$cm_query") || { echo "No ConfigMap found matching: $cm_query" >&2; return 1; }
    echo "Describing: $cm"
    kubectl describe "$cm"
}
