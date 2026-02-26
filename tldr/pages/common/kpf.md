# kpf

> Port-forward a local port to a port on a Kubernetes pod matched by name query.
> Fuzzy-matches against `kubectl get pods -o name` and returns the first hit.
> Custom kubectl helper. See also: `kubectl port-forward`.

- Forward local port 8080 to pod port 80:

`kpf {{my-app}} {{8080}}:{{80}}`

- Forward local port 5432 to a Postgres pod's 5432:

`kpf {{postgres}} {{5432}}:{{5432}}`

- Forward local port 3000 to a Node.js app's port 3000:

`kpf {{api-service}} {{3000}}:{{3000}}`

- Access a Redis pod from localhost:

`kpf {{redis}} {{6379}}:{{6379}}`
