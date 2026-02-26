# kpod

> Find and inspect a Kubernetes pod by name query.
> Fuzzy-matches against `kubectl get pods -o name` and returns the first hit.
> Custom kubectl helper. See also: `kubectl get pod`.

- Get info for a pod matching a query:

`kpod {{my-app}}`

- Match a pod by partial name (e.g. matches "my-app-7d9f4b-xkqzp"):

`kpod {{my-app}}`

- Print only the matched pod name (useful for scripting):

`kpod {{my-app}} -n`

- Pipe the pod name into another command:

`kubectl describe pod $(kpod {{my-app}} -n)`
