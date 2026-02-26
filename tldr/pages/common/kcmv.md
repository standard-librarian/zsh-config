# kcmv

> View a Kubernetes ConfigMap matched by name query as YAML.
> Fuzzy-matches against `kubectl get cm -o name` and returns the first hit.
> Custom kubectl helper. See also: `kubectl get configmap -o yaml`.

- View the full YAML of a ConfigMap:

`kcmv {{app-config}}`

- Page through a large ConfigMap:

`kcmv {{app-config}} | less`

- Extract a specific key's value:

`kcmv {{app-config}} | grep {{DATABASE_URL}}`
