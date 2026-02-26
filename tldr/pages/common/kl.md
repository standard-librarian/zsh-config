# kl

> Tail logs for a Kubernetes pod matched by name query.
> Fuzzy-matches against `kubectl get pods -o name` and returns the first hit.
> Custom kubectl helper. See also: `kubectl logs`.

- Show the full log output for a pod:

`kl {{my-app}}`

- Follow (stream) live log output:

`kl {{my-app}} -f`

- Show only the last 50 lines:

`kl {{my-app}} -t {{50}}`

- Follow logs and start from the last 100 lines:

`kl {{my-app}} -f -t {{100}}`

- Grep log output on the fly:

`kl {{my-app}} -t {{200}} | grep {{ERROR}}`
