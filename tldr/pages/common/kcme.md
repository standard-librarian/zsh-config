# kcme

> Edit a Kubernetes ConfigMap matched by name query in your default editor.
> Changes are applied to the cluster immediately on save.
> Fuzzy-matches against `kubectl get cm -o name` and returns the first hit.
> Custom kubectl helper. See also: `kubectl edit configmap`.

- Open a ConfigMap for editing:

`kcme {{app-config}}`

- Edit a feature-flags ConfigMap:

`kcme {{feature-flags}}`

- Edit environment-specific config:

`kcme {{api-env-config}}`
