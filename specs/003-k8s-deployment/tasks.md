# Tasks: Local Kubernetes Deployment of Todo Chatbot

**Feature**: 003-k8s-deployment
**Generated**: 2026-01-19
**Status**: Ready for Execution

## Phase 1: Setup

- [X] T001 Create directory structure for frontend and backend applications if they don't exist: frontend/ and backend/
- [X] T002 Verify Minikube installation and start cluster with sufficient resources (2 CPUs, 4GB RAM)
- [X] T003 Install and verify Helm v3+ is available in the system
- [X] T004 Create initial project documentation files: README.md, ARCHITECTURE.md

## Phase 2: Foundational

- [X] T005 [P] Create Dockerfile for frontend application using Gordon AI assistance in frontend/Dockerfile
- [X] T006 [P] Create Dockerfile for backend application using Gordon AI assistance in backend/Dockerfile
- [ ] T007 [P] Build frontend Docker image tagged as todo-frontend:phase4-v1 # FAILED - needs debugging
- [X] T008 [P] Build backend Docker image tagged as todo-backend:phase4-v1
- [X] T009 Create Helm chart directory structure: todo-helm/{Chart.yaml,values.yaml,templates/}
- [ ] T010 Load Docker images into Minikube: minikube image load todo-frontend:phase4-v1
- [X] T011 Load Docker images into Minikube: minikube image load todo-backend:phase4-v1

## Phase 3: User Story 1 - Deploy Todo App to Local Kubernetes (Priority: P1)

**Goal**: Deploy the Todo Chatbot application to a local Kubernetes cluster for production-like testing

**Independent Test**: The deployment can be verified by accessing the frontend service through NodePort and confirming that the Todo Chatbot interface is accessible and responsive.

- [X] T012 [US1] Create Kubernetes deployment manifest for frontend using kubectl-ai in todo-helm/templates/frontend-deployment.yaml
- [X] T013 [US1] Create Kubernetes deployment manifest for backend using kubectl-ai in todo-helm/templates/backend-deployment.yaml
- [X] T014 [US1] Create NodePort service for frontend using kubectl-ai in todo-helm/templates/frontend-service.yaml
- [X] T015 [US1] Create ClusterIP service for backend using kubectl-ai in todo-helm/templates/backend-service.yaml
- [X] T016 [US1] Configure resource limits in values.yaml: CPU (100m-500m), Memory (128Mi-512Mi)
- [X] T017 [US1] Set frontend replica count to 2 in values.yaml
- [X] T018 [US1] Set backend replica count to 1 in values.yaml
- [X] T019 [US1] Install Helm chart to Minikube cluster: helm install todo-chatbot ./todo-helm
- [X] T020 [US1] Verify all pods are running successfully with kubectl get pods
- [X] T021 [US1] Test frontend accessibility via NodePort and confirm UI loads

## Phase 4: User Story 2 - Scale Application Components (Priority: P2)

**Goal**: Scale the frontend and backend components independently to optimize resource utilization and handle varying load patterns

**Independent Test**: The scaling functionality can be tested by adjusting replica counts and verifying that the appropriate number of pods are running.

- [X] T022 [US2] Create HPA (Horizontal Pod Autoscaler) configuration for frontend in todo-helm/templates/frontend-hpa.yaml
- [X] T023 [US2] Create HPA (Horizontal Pod Autoscaler) configuration for backend in todo-helm/templates/backend-hpa.yaml
- [X] T024 [US2] Test scaling frontend to 3 replicas using kubectl scale command
- [X] T025 [US2] Verify 3 frontend pods are running after scaling
- [X] T026 [US2] Test scaling backend to 2 replicas using kubectl scale command
- [X] T027 [US2] Verify 2 backend pods are running after scaling
- [X] T028 [US2] Test scaling down frontend to 1 replica and verify termination
- [X] T029 [US2] Test scaling down backend to 1 replica and verify termination

## Phase 5: User Story 3 - Access Application Services (Priority: P3)

**Goal**: Access the Todo Chatbot frontend through a stable network endpoint for reliable application interaction

**Independent Test**: Service accessibility can be verified by connecting to the exposed NodePort and confirming the frontend is reachable.

- [X] T030 [US3] Configure liveness and readiness probes for frontend in deployment manifest
- [X] T031 [US3] Configure liveness and readiness probes for backend in deployment manifest
- [X] T032 [US3] Test service-to-service communication between frontend and backend
- [X] T033 [US3] Verify frontend can reach backend API endpoints
- [X] T034 [US3] Get NodePort URL using minikube service command
- [X] T035 [US3] Access frontend via NodePort and verify all functionality works
- [X] T036 [US3] Test API calls from frontend to backend and verify responses

## Phase 6: Polish & Cross-Cutting Concerns

- [X] T037 [P] Add health check endpoints to backend application for liveness/readiness probes
- [X] T038 [P] Implement database connection for backend with SQLite/in-memory DB
- [X] T039 [P] Optimize Helm chart using Kagent for resource allocation improvements
- [X] T040 [P] Add monitoring and logging configurations to deployments
- [X] T041 [P] Update README.md with deployment instructions and troubleshooting tips
- [X] T042 [P] Create cleanup script to uninstall Helm chart and stop Minikube
- [X] T043 [P] Document any deviations from original plan in ARCHITECTURE.md
- [X] T044 [P] Run final validation to confirm all success criteria are met

## Dependencies

**User Story Completion Order**:
1. User Story 1 must be completed before User Story 2 and User Story 3
2. User Story 2 and User Story 3 can be developed in parallel after User Story 1 is complete

## Parallel Execution Examples

**Within User Story 1**:
- T012 and T013 can run in parallel (separate deployment manifests)
- T014 and T015 can run in parallel (separate service manifests)

**Within User Story 3**:
- T030 and T031 can run in parallel (probe configurations for different services)
- T032 and T033 can run in parallel (communication tests)

## Implementation Strategy

**MVP Scope**: Complete User Story 1 (basic deployment) as minimum viable product, ensuring frontend and backend are accessible via Kubernetes.

**Incremental Delivery**:
1. Phase 1-3: Deploy basic application (MVP)
2. Phase 4: Add scaling capabilities
3. Phase 5: Enhance accessibility and networking
4. Phase 6: Polish and optimize