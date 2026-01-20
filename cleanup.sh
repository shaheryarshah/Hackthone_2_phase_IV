#!/bin/bash

# Cleanup script for Todo Chatbot deployment

echo "Stopping and deleting Minikube cluster..."
minikube delete

echo "Uninstalling Helm release..."
helm uninstall todo-chatbot 2>/dev/null || echo "Helm release not found or already uninstalled"

echo "Removing Docker images..."
docker rmi todo-frontend:phase4-v1 2>/dev/null || echo "Frontend image not found"
docker rmi todo-backend:phase4-v1 2>/dev/null || echo "Backend image not found"

echo "Cleanup completed!"