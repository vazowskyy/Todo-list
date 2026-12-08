# Todo-list

## Wymagania

Docker, `kind`, `kubectl`

## Kroki

```bash
kind create cluster --name todo
docker build -t todo-app:local .
kind load docker-image todo-app:local --name todo

kubectl apply -f k8s/kubernetes.yaml
kubectl get pods
kubectl port-forward svc/app 8000:80
```

## Co dodać

1. readinessProbe / livenessProbe na `/health`
2. trwałe dane bazy: PVC/StatefulSet
3. ConfigMap
4. limity zasobów (requests/limits)
5. osobny namespace, Ingress, drugi pod aplikacji (`kubectl scale`)
