# krm

> Delete a Kubernetes pod matched by name query.
> The pod will be rescheduled by its controller (Deployment/StatefulSet) automatically.
> Fuzzy-matches against `kubectl get pods -o name` and returns the first hit.
> Custom kubectl helper. See also: `kubectl delete pod`.

- Delete (restart) a pod by name query:

`krm {{my-app}}`

- Preview which pod would be deleted without deleting it:

`kpod {{my-app}} -n`

- Force-restart a stuck pod:

`krm {{my-app-worker}}`
