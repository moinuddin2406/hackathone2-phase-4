# Kubernetes Deployment AI Agent - Minikube Deployment Guide

## Overview
This guide explains how to deploy the Cloud Native Todo Chatbot system on Minikube using kubectl-ai for intelligent Kubernetes operations. The deployment includes creating namespaces, deploying frontend and backend services, configuring services, and ensuring proper inter-service communication.

## Prerequisites
- Minikube installed and running
- kubectl-ai installed and configured
- Docker images for frontend and backend built and available
- kubectl configured to connect to Minikube

## Step 1: Start Minikube and Verify Connection

### Command: `minikube start`
**Explanation**: Starts the Minikube cluster with default settings.

### Command: `kubectl-ai verify connection`
**Explanation**: Uses kubectl-ai to verify that kubectl is properly connected to the Minikube cluster.

## Step 2: Create Namespace for Todo Chatbot Application

### Command: `kubectl-ai create namespace todo-chatbot-system`
**Explanation**: Creates a dedicated namespace for the Todo Chatbot application to isolate resources and enable easier management.

### Command: `kubectl-ai set context --namespace=todo-chatbot-system`
**Explanation**: Sets the default namespace context to the newly created namespace.

## Step 3: Deploy Database (PostgreSQL)

### Command: `kubectl-ai create secret generic postgres-secrets --from-literal=password=pg_password --from-literal=username=pg_user --from-literal=db=todo_db`
**Explanation**: Creates a secret to store database credentials securely.

### Command: `kubectl-ai deploy database --name=todo-postgres --image=postgres:15-alpine --port=5432 --storage=1Gi --env-from-secret=postgres-secrets`
**Explanation**: Deploys a PostgreSQL database with persistent storage and environment variables from the secret.

### Command: `kubectl-ai expose service --name=todo-postgres --port=5432 --target-port=5432 --type=ClusterIP`
**Explanation**: Exposes the PostgreSQL database internally within the cluster.

## Step 4: Deploy Backend Service (FastAPI Todo Chatbot)

### Command: `kubectl-ai create secret generic backend-secrets --from-literal=secret_key=backend_secret --from-literal=openai_api_key=openai_key_here`
**Explanation**: Creates a secret to store backend service credentials securely.

### Command: `kubectl-ai deploy service --name=todo-backend --image=todo-chatbot-backend:latest --port=8000 --replicas=2 --env-from-secret=backend-secrets --env=DATABASE_URL=postgresql://pg_user:pg_password@todo-postgres:5432/todo_db`
**Explanation**: Deploys the backend service with multiple replicas for high availability and connects it to the database.

### Command: `kubectl-ai expose service --name=todo-backend --port=8000 --target-port=8000 --type=ClusterIP`
**Explanation**: Exposes the backend service internally within the cluster for frontend access.

## Step 5: Deploy Frontend Service (Next.js Todo UI)

### Command: `kubectl-ai deploy service --name=todo-frontend --image=todo-chatbot-frontend:latest --port=3000 --replicas=2 --env=NEXT_PUBLIC_API_URL=http://todo-backend:8000`
**Explanation**: Deploys the frontend service with multiple replicas and configures it to communicate with the backend service.

### Command: `kubectl-ai expose service --name=todo-frontend --port=3000 --target-port=3000 --type=NodePort`
**Explanation**: Exposes the frontend service externally using NodePort to make it accessible from outside the cluster.

## Step 6: Configure Ingress for External Access

### Command: `kubectl-ai enable addon ingress`
**Explanation**: Enables the ingress addon in Minikube for advanced routing capabilities.

### Command: `kubectl-ai create ingress --name=todo-ingress --rules='[{path: "/", serviceName: "todo-frontend", servicePort: 3000}]'`
**Explanation**: Creates an ingress resource to route external traffic to the frontend service.

## Step 7: Set Up Inter-Service Communication

### Command: `kubectl-ai configure network-policy --name=allow-backend-to-db --namespace=todo-chatbot-system --pod-selector=app=todo-backend --allow-connections-to=app=todo-postgres`
**Explanation**: Creates a network policy to allow communication between the backend and database services.

### Command: `kubectl-ai configure network-policy --name=allow-frontend-to-backend --namespace=todo-chatbot-system --pod-selector=app=todo-frontend --allow-connections-to=app=todo-backend`
**Explanation**: Creates a network policy to allow communication between the frontend and backend services.

## Step 8: Apply Resource Limits and Requests

### Command: `kubectl-ai set resources --deployment=todo-backend --limits=cpu=500m,memory=512Mi --requests=cpu=200m,memory=256Mi`
**Explanation**: Sets resource limits and requests for the backend deployment to ensure proper resource allocation.

### Command: `kubectl-ai set resources --deployment=todo-frontend --limits=cpu=300m,memory=256Mi --requests=cpu=100m,memory=128Mi`
**Explanation**: Sets resource limits and requests for the frontend deployment to ensure proper resource allocation.

## Step 9: Configure Health Checks

### Command: `kubectl-ai set probe --deployment=todo-backend --liveness-path=/health --readiness-path=/ready --port=8000`
**Explanation**: Configures liveness and readiness probes for the backend service to ensure proper health monitoring.

### Command: `kubectl-ai set probe --deployment=todo-frontend --liveness-path=/health --readiness-path=/health --port=3000`
**Explanation**: Configures liveness and readiness probes for the frontend service to ensure proper health monitoring.

## Step 10: Verify Deployment

### Command: `kubectl-ai verify deployment --name=todo-frontend`
**Explanation**: Verifies that the frontend deployment is running correctly with the expected number of replicas.

### Command: `kubectl-ai verify deployment --name=todo-backend`
**Explanation**: Verifies that the backend deployment is running correctly with the expected number of replicas.

### Command: `kubectl-ai verify service --name=todo-postgres`
**Explanation**: Verifies that the database service is running correctly.

### Command: `kubectl-ai get services`
**Explanation**: Lists all services to confirm they are properly exposed.

### Command: `kubectl-ai get pods`
**Explanation**: Lists all pods to confirm they are running without issues.

## Step 11: Access the Application

### Command: `minikube service todo-frontend --url`
**Explanation**: Gets the external URL for the frontend service to access the application.

## Step 12: Monitor the Deployment

### Command: `kubectl-ai monitor logs --deployment=todo-backend`
**Explanation**: Monitors the logs of the backend deployment for any issues.

### Command: `kubectl-ai monitor logs --deployment=todo-frontend`
**Explanation**: Monitors the logs of the frontend deployment for any issues.

## Fallback to Standard kubectl Commands

If kubectl-ai commands are unavailable, use these equivalent kubectl commands:

### 1. Create Namespace
```bash
kubectl create namespace todo-chatbot-system
kubectl config set-context --current --namespace=todo-chatbot-system
```

### 2. Deploy Database
```bash
kubectl create secret generic postgres-secrets --from-literal=password=pg_password --from-literal=username=pg_user --from-literal=db=todo_db
kubectl create deployment todo-postgres --image=postgres:15-alpine
kubectl patch deployment todo-postgres -p '{"spec":{"template":{"spec":{"containers":[{"name":"postgres","envFrom":[{"secretRef":{"name":"postgres-secrets"}}],"ports":[{"containerPort":5432}],"volumeMounts":[{"mountPath":"/var/lib/postgresql/data","name":"postgres-storage"}]}],"volumes":[{"name":"postgres-storage","persistentVolumeClaim":{"claimName":"postgres-pvc"}}]}}}}'
kubectl create service clusterip todo-postgres --tcp=5432:5432
```

### 3. Deploy Backend
```bash
kubectl create secret generic backend-secrets --from-literal=secret_key=backend_secret --from-literal=openai_api_key=openai_key_here
kubectl create deployment todo-backend --image=todo-chatbot-backend:latest
kubectl patch deployment todo-backend -p '{"spec":{"template":{"spec":{"containers":[{"name":"todo-backend","ports":[{"containerPort":8000}],"env":[{"name":"DATABASE_URL","value":"postgresql://pg_user:pg_password@todo-postgres:5432/todo_db"}],"envFrom":[{"secretRef":{"name":"backend-secrets"}}]}]}}}}'
kubectl create service clusterip todo-backend --tcp=8000:8000
```

### 4. Deploy Frontend
```bash
kubectl create deployment todo-frontend --image=todo-chatbot-frontend:latest
kubectl patch deployment todo-frontend -p '{"spec":{"template":{"spec":{"containers":[{"name":"todo-frontend","ports":[{"containerPort":3000}],"env":[{"name":"NEXT_PUBLIC_API_URL","value":"http://todo-backend:8000"}]}]}}}}'
kubectl create service nodeport todo-frontend --tcp=3000:3000
```

## Troubleshooting Commands

### 1. Check Pod Status
```bash
kubectl-ai get pods --status=error
```

### 2. Describe Resources
```bash
kubectl-ai describe pod <pod-name>
```

### 3. Check Events
```bash
kubectl-ai get events --sort-by='.lastTimestamp'
```

## Conclusion

This guide provides a comprehensive approach to deploying the Cloud Native Todo Chatbot system on Minikube using kubectl-ai for intelligent Kubernetes operations. The deployment includes proper namespace isolation, secure secret management, inter-service communication configuration, and health monitoring. When kubectl-ai is unavailable, standard kubectl commands can be used as a fallback.