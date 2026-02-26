# kdesc

> Describe a Kubernetes pod matched by name query.
> Shows events, resource limits, image, node, and readiness state.
> Fuzzy-matches against `kubectl get pods -o name` and returns the first hit.
> Custom kubectl helper. See also: `kubectl describe pod`.

- Describe a pod and read its events:

`kdesc {{my-app}}`

- Describe and page through the output:

`kdesc {{my-app}} | less`

- Check why a pod is crash-looping:

`kdesc {{my-app}} | grep -A5 {{Events}}`

- Check resource requests and limits:

`kdesc {{my-app}} | grep -A6 {{Limits}}`
