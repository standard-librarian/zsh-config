# kcmd

> Describe a Kubernetes ConfigMap matched by name query.
> Shows metadata, labels, annotations, and all key/value data entries.
> Fuzzy-matches against `kubectl get cm -o name` and returns the first hit.
> Custom kubectl helper. See also: `kubectl describe configmap`.

- Describe a ConfigMap and read its data keys:

`kcmd {{app-config}}`

- Page through the output:

`kcmd {{app-config}} | less`

- List only the data keys in a ConfigMap:

`kcmd {{app-config}} | grep "^Data" -A100`
