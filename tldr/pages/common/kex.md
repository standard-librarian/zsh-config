# kex

> Exec into a Kubernetes pod matched by name query.
> Fuzzy-matches against `kubectl get pods -o name` and returns the first hit.
> Default shell is /bin/sh if no command is given.
> Custom kubectl helper. See also: `kubectl exec`.

- Open an interactive /bin/sh shell in a pod:

`kex {{my-app}}`

- Open a bash shell instead:

`kex {{my-app}} /bin/bash`

- Run a one-off command inside the pod:

`kex {{my-app}} env`

- Print a file from inside the pod:

`kex {{my-app}} cat {{/etc/config/settings.yaml}}`

- Check the Node.js version running in the pod:

`kex {{my-app}} node --version`
