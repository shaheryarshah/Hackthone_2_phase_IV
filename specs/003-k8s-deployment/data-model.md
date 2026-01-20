# Data Model: Local Kubernetes Deployment of Todo Chatbot

**Date**: 2026-01-19
**Feature**: 003-k8s-deployment

## Entity: Todo Item
**Description**: Represents a task or item in the Todo application, stored in the SQLite database
- **Fields**:
  - id: Unique identifier (UUID/string)
  - title: Task title (string, required)
  - description: Task details (string, optional)
  - completed: Task completion status (boolean, default: false)
  - createdAt: Creation timestamp (datetime)
  - updatedAt: Last update timestamp (datetime)
- **Validation Rules**:
  - Title must be 1-255 characters
  - Description must be 0-1000 characters
  - Completed status must be boolean
- **State Transitions**:
  - Created → Active (default state)
  - Active ↔ Completed (toggle based on user action)

## Entity: Deployment Configuration
**Description**: Defines how the frontend and backend applications are deployed and scaled in Kubernetes
- **Fields**:
  - deploymentName: Name of the Kubernetes deployment (string)
  - replicaCount: Number of pod replicas (integer, min: 1)
  - image: Docker image reference (string, required)
  - resources: Resource constraints (object with CPU/memory limits)
  - environment: Environment variables (key-value pairs)
  - healthChecks: Liveness and readiness probe configuration (object)
- **Validation Rules**:
  - Replica count must be positive integer
  - Image must follow proper Docker tag format
  - Resources must comply with constitutional limits
- **State Transitions**:
  - Pending → Deployed (successful pod creation)
  - Deployed ↔ Scaling (replica adjustments)
  - Deployed ↔ Failed (error recovery)

## Entity: Service Configuration
**Description**: Defines network connectivity between frontend and backend services, and external access to frontend
- **Fields**:
  - serviceName: Name of the Kubernetes service (string)
  - serviceType: Type of service (NodePort, ClusterIP, LoadBalancer)
  - port: Service port (integer, 1-65535)
  - targetPort: Target port on pods (integer, 1-65535)
  - selector: Labels to match pods (key-value pairs)
  - externalTrafficPolicy: Policy for external traffic (string)
- **Validation Rules**:
  - Port numbers must be valid
  - Service type must be one of allowed values
  - Selector labels must match deployment labels
- **State Transitions**:
  - Pending → Available (service accessible)
  - Available ↔ Unavailable (pod failures)