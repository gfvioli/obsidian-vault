---
id: kubectl
aliases:
  - "kubectl cheatsheet"
tags:
  - k8s
  - tools/terminal
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# kubectl

**Up:** [[Kubernetes MOC]] · [[Terminal Workflow MOC]]

## Cheatsheet
```bash
alias k=kubectl          # my aliases (zsh): ka, kg, kd, kdel, kl, kgpo, kgd, ke, kcns <ns>
k config get-contexts; k config use-context <ctx>
k get pods -A -o wide
k get deploy,svc,ing -n app
k describe pod <p>                 # look at Events at the bottom
k logs -f deploy/web --all-containers
k exec -it <p> -- sh
k port-forward svc/web 8080:80
k apply -f . ; k diff -f .
k explain deployment.spec.strategy --recursive
k get pod <p> -o yaml | less
k top pods                         # needs metrics-server
k debug -it <p> --image=nicolaka/netshoot --target=<container>
k get events --sort-by=.lastTimestamp
```

## Plugins (via krew) & helpers
- `kubectx` / `kubens`: switch context/namespace quickly
- `stern`: tail logs across many pods
- [[k9s]]: TUI for everything above

Installed and version-managed with [[mise]].

## Related
- [[Kubernetes]]
- [[Namespace]]

## References
- [kubectl Quick Reference](https://kubernetes.io/docs/reference/kubectl/quick-reference/)
- [krew plugin manager](https://krew.sigs.k8s.io/)
- [kubectx / kubens](https://github.com/ahmetb/kubectx)
- [stern](https://github.com/stern/stern)
