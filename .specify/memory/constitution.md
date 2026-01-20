<!-- SYNC IMPACT REPORT:
Version change: N/A (initial version) → 1.0.0
Modified principles: N/A
Added sections: Core Principles, Technology & Stack Rules, Quality & Documentation Standards
Removed sections: N/A
Templates requiring updates: ✅ Updated
Follow-up TODOs: None
-->
# Project Constitution for Cloud-Native Todo Chatbot (Hackathon Phase IV)

## Core Principles
- Strictly follow Spec-Driven Development: No manual coding allowed. All code, manifests, charts generated via AI from specs.
- Use AI-assisted tools only: Gordon for Docker, kubectl-ai & kagent for K8s operations.
- Prefer simplicity: Minimal YAML, no over-engineering.
- All generated artifacts must be production-grade but suitable for local Minikube.

## Technology & Stack Rules
- Containerization: Docker + Gordon AI assistance.
- Images: tag format todo-frontend:phase4-v1, todo-backend:phase4-v1.
- Kubernetes: Minikube only, Helm v3+ charts.
- Deployments: Always include resource requests/limits (CPU: 100m-500m, Memory: 128Mi-512Mi).
- Services: NodePort for frontend, ClusterIP for backend.
- Replicas: Frontend 2+, Backend 1 (scalable via kubectl-ai).
- Security: Run as non-root, read-only root FS where possible.
- Helm: Use values.yaml for all configurable params (replicas, image tags, ports).

## Quality & Documentation Standards
- All deployments must include health checks (liveness/readiness probes).
- Helm charts must follow best practices: proper templating, parameterization, and documentation.
- Include comprehensive README with setup, deployment, and operational instructions.
- Implement proper logging and monitoring in all services.
- All configurations must be version-controlled and reviewed before deployment.

## Governance
This constitution governs all development, deployment, and operational activities for the Cloud-Native Todo Chatbot project. All team members must adhere to these principles and guidelines. Any deviations require explicit approval and documentation of the rationale.

**Version**: 1.0.0 | **Ratified**: 2026-01-19 | **Last Amended**: 2026-01-19