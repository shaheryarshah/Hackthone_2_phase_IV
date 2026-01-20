# Architecture Document: Local Kubernetes Deployment of Todo Chatbot

## Overview
This document describes the architecture for deploying the Todo Chatbot application to a local Kubernetes cluster using Helm charts. The architecture follows cloud-native principles with containerized services and declarative infrastructure.

## System Components

### Frontend Service
- **Technology**: React-based UI
- **Port**: 3000
- **Replicas**: 2 (for high availability)
- **Service Type**: NodePort (external access)
- **Purpose**: Provides the Todo Chatbot user interface

### Backend Service
- **Technology**: FastAPI server
- **Port**: 5000
- **Replicas**: 1 (scalable)
- **Service Type**: ClusterIP (internal access)
- **Database**: In-memory DB or SQLite
- **Purpose**: Provides API endpoints for the Todo Chatbot

## Infrastructure Components

### Containerization
- **Docker Images**:
  - `todo-frontend:phase4-v1`
  - `todo-backend:phase4-v1`
- **Security**: Non-root user execution, read-only root filesystem where possible

### Orchestration
- **Platform**: Kubernetes
- **Deployment Tool**: Helm v3+
- **Cluster**: Minikube (local development)
- **Configuration**: Declarative YAML manifests managed through Helm templates

### Resource Management
- **CPU Limits**: 100m-500m
- **Memory Limits**: 128Mi-512Mi
- **Health Checks**: Liveness and readiness probes
- **Scalability**: Horizontal Pod Autoscaler configurations

## Deployment Architecture

### Helm Chart Structure
```
todo-helm/
├── Chart.yaml
├── values.yaml
├── templates/
│   ├── frontend-deployment.yaml
│   ├── backend-deployment.yaml
│   ├── frontend-service.yaml
│   ├── backend-service.yaml
│   └── hpa.yaml
```

### Network Topology
- External access to frontend via NodePort
- Internal communication between frontend and backend via ClusterIP
- Service discovery through Kubernetes DNS

## AI Tool Integration

### Gordon
- Dockerfile generation
- Image optimization
- Security scanning

### kubectl-ai
- Kubernetes manifest generation
- Deployment configuration
- Resource optimization

### Kagent
- Performance optimization
- Resource allocation suggestions
- Best practice enforcement

## Deviations from Original Plan

1. **Frontend Build Issue**: The original plan called for a production build of the frontend, but due to TypeScript errors in the Next.js code, a development server approach was used initially. The Dockerfile was modified to run in development mode.

2. **Health Check Endpoints**: Added explicit health check endpoints (`/health` and `/`) to support Kubernetes liveness and readiness probes.

3. **Service Communication**: Backend service is accessible via `todo-chatbot-backend:5000` from within the cluster, which the frontend uses for API calls.

4. **Database Configuration**: Backend uses SQLite with a file path `sqlite:///./todo_chatbot.db` as specified in the deployment.