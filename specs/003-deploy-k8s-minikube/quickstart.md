# Quickstart: Deploy Todo AI Chatbot to Kubernetes

## Prerequisites

- Docker Desktop with AI features enabled (for Gordon)
- Minikube installed and running
- Helm installed
- kubectl installed and configured

## Setup

1. Start Minikube:
   ```bash
   minikube start
   ```

2. Clone or navigate to the project directory:
   ```bash
   cd hackathon/phase-4
   ```

## Deployment Steps

1. Containerize the frontend and backend using Gordon (Docker AI):
   ```bash
   docker ai "Create Dockerfile for Next.js frontend in ./frontend"
   docker ai "Create Dockerfile for FastAPI backend in ./backend"
   ```

2. Build Docker images:
   ```bash
   docker build -t todo-frontend:latest ./frontend
   docker build -t todo-backend:latest ./backend
   ```

3. Generate Helm charts using kubectl-ai or kagent:
   ```bash
   kubectl-ai "Create Helm chart for Todo AI Chatbot with frontend and backend deployments and services"
   ```

4. Install the Helm chart:
   ```bash
   helm install todo-chatbot ./helm-chart
   ```

5. Verify the deployment:
   ```bash
   kubectl get pods
   kubectl get services
   ```

6. Access the application:
   ```bash
   minikube service todo-frontend-service --url
   ```

## Verification

- Check that all pods are running: `kubectl get pods`
- Check that services are available: `kubectl get services`
- Access the frontend in your browser using the URL from `minikube service todo-frontend-service --url`
- Verify that you can log in and create tasks