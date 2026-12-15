---
id: "Kubernetes Service"
aliases:
  - Service
  - ClusterIP
  - NodePort
  - "LoadBalancer service"
tags:
  - k8s
  - networking
type: zettel
status: seedling
area: devops
project: ""
created: 2026-12-15
---
# Kubernetes Service

**Up:** [[Kubernetes MOC]] · [[Networking MOC]]

## What it is
A stable virtual IP + DNS name in front of a changing set of [[Pod]]s, selected by **labels**.
DNS: `<svc>.<namespace>.svc.cluster.local`

## Types
| Type | Reachable from | Notes |
|---|---|---|
| `ClusterIP` (default) | inside the cluster | most services |
| `NodePort` | `<nodeIP>:30000-32767` | rarely used directly |
| `LoadBalancer` | outside, via cloud [[Load Balancer]] | one LB per service is $$, so use [[Ingress]]/[[Gateway API]] |
| `ExternalName` | n/a | CNAME to an external [[DNS]] name |
| Headless (`clusterIP: None`) | n/a | DNS returns pod IPs directly (StatefulSets) |

## Example
```yaml
apiVersion: v1
kind: Service
metadata: { name: web }
spec:
  selector: { app: web }
  ports:
    - port: 80        # service port
      targetPort: 8080  # container port
```

## Debugging
```bash
kubectl get endpointslices -l kubernetes.io/service-name=web   # empty? selector doesn't match labels
kubectl run tmp --rm -it --image=nicolaka/netshoot -- curl web.default
```

## Related
- [[Ingress]]
- [[Kubernetes Networking]]: kube-proxy implements services
- [[DNS]]

## References
- [Kubernetes docs: Service](https://kubernetes.io/docs/concepts/services-networking/service/)
- [Kubernetes docs: DNS for Services and Pods](https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/)
- [netshoot (network debugging container)](https://github.com/nicolaka/netshoot)
