# Quickstart Guide: Local Kubernetes Deployment of Todo Chatbot

**Date**: 2026-01-19
**Feature**: 003-k8s-deployment

## Prerequisites

- Docker installed and running
- Minikube installed and configured
- Helm v3+ installed
- kubectl installed and configured
- Gordon (AI Docker assistant)
- kubectl-ai (AI Kubernetes assistant)

## Setup Instructions

### 1. Start Minikube Cluster

```bash
minikube start --cpus=2 --memory=4096MB
```

### 2. Clone the Repository

```bash
git clone <repository-url>
cd <repository-directory>
```

### 3. Build Docker Images

Using Gordon AI assistant to create and build Docker images:

```bash
# Navigate to frontend directory
cd frontend
gordon create dockerfile --app-type react --port 3000

# Navigate to backend directory
cd ../backend
gordon create dockerfile --app-type python-fastapi --port 5000
```

### 4. Build and Tag Images

```bash
# Build frontend image
docker build -t todo-frontend:phase4-v1 .

# Build backend image
docker build -t todo-backend:phase4-v1 .
```

### 5. Load Images into Minikube

```bash
minikube image load todo-frontend:phase4-v1
minikube image load todo-backend:phase4-v1
```

### 6. Create Helm Chart

Using kubectl-ai to generate Helm chart:

```bash
kubectl-ai create helm-chart --name todo-chatbot --namespace default
```

### 7. Customize Helm Values

Edit the values.yaml file to set:

```yaml
frontend:
  replicaCount: 2
  image:
    repository: todo-frontend
    tag: phase4-v1
  service:
    type: NodePort
    port: 3000
  resources:
    requests:
      cpu: 100m
      memory: 128Mi
    limits:
      cpu: 300m
      memory: 256Mi

backend:
  replicaCount: 1
  image:
    repository: todo-backend
    tag: phase4-v1
  service:
    type: ClusterIP
    port: 5000
  resources:
    requests:
      cpu: 100m
      memory: 128Mi
    limits:
      cpu: 500m
      memory: 512Mi
```

### 8. Deploy with Helm

```bash
helm install todo-chatbot ./todo-chatbot --values values.yaml
```

### 9. Verify Deployment

```bash
# Check pods
kubectl get pods

# Check services
kubectl get services

# Get frontend NodePort
kubectl get service todo-chatbot-frontend -o jsonpath='{.spec.ports[0].nodePort}'
```

### 10. Access the Application

Get the Minikube IP and access the frontend:

```bash
minikube ip
# Then navigate to http://<minikube-ip>:<nodeport>
```

## Troubleshooting

### Common Issues

1. **Insufficient Resources**: Increase Minikube resources if pods are stuck in Pending state
2. **Image Pull Errors**: Ensure images are loaded into Minikube with `minikube image load`
3. **Service Unreachable**: Verify NodePort is available and firewall rules

### Useful Commands

```bash
# Check pod logs
kubectl logs -l app=todo-frontend
kubectl logs -l app=todo-backend

# Scale deployments
kubectl scale deployment todo-chatbot-frontend --replicas=3

# Port forward for testing
kubectl port-forward svc/todo-chatbot-frontend 3000:3000
```

## Cleanup

```bash
# Uninstall Helm release
helm uninstall todo-chatbot

# Stop Minikube
minikube stop
```