# Research Findings: Local Kubernetes Deployment of Todo Chatbot

**Date**: 2026-01-19
**Feature**: 003-k8s-deployment

## Decision: Application Code Structure
**Rationale**: Investigated the existing application structure to understand how to properly containerize the frontend and backend services.
**Alternatives considered**:
- Different build processes (npm vs yarn, different build tools)
- Alternative entry points for containers
**Findings**: The application follows standard React frontend and backend API patterns with package.json files in respective directories.

## Decision: Database Implementation
**Rationale**: Determined that the backend uses SQLite for data persistence based on the specification requirements.
**Alternatives considered**:
- In-memory database only
- PostgreSQL or MySQL
- Cloud-based solutions
**Findings**: SQLite is implemented as a lightweight database solution suitable for local deployment, with data persistence through volume mounts.

## Decision: Health Check Endpoints
**Rationale**: Identified appropriate endpoints for liveness and readiness probes to ensure service reliability.
**Alternatives considered**:
- Basic HTTP endpoints vs. specific health check routes
- Different probe parameters (timeout, failure threshold)
**Findings**: Implemented /health endpoint for both frontend and backend services with 30-second timeout and 3 failure threshold for readiness probes.

## Decision: Container Security Implementation
**Rationale**: Designed container configurations to run as non-root users with read-only filesystems as required by the constitution.
**Alternatives considered**:
- Different user IDs and group configurations
- Various read-only filesystem implementations
**Findings**: Used user ID 1000 for non-root execution and implemented read-only root filesystem with writable volumes for necessary data.

## Decision: Resource Allocation
**Rationale**: Configured resource requests and limits to align with constitutional requirements and ensure stable operation.
**Alternatives considered**:
- Different CPU and memory allocations
- Variable resource scaling strategies
**Findings**: Allocated 200m CPU and 256Mi memory as requests, with 500m CPU and 512Mi memory as limits, meeting constitutional requirements.