# Data Model: Deploy Todo AI Chatbot to Kubernetes

## Kubernetes Resources

### Deployment
- **apiVersion**: apps/v1
- **kind**: Deployment
- **metadata**: name, namespace, labels
- **spec**: 
  - replicas: number of pod instances
  - selector: label selector for pods
  - template: pod template with containers, volumes, and labels

### Service
- **apiVersion**: v1
- **kind**: Service
- **metadata**: name, namespace, labels
- **spec**:
  - selector: label selector for pods
  - ports: list of port mappings
  - type: Service type (ClusterIP, NodePort, LoadBalancer)

### ConfigMap
- **apiVersion**: v1
- **kind**: ConfigMap
- **metadata**: name, namespace, labels
- **data**: key-value pairs of configuration data

### Secret
- **apiVersion**: v1
- **kind**: Secret
- **metadata**: name, namespace, labels
- **data**: key-value pairs of base64-encoded sensitive data

## Application Configuration Parameters

### Frontend Configuration
- NEXT_PUBLIC_API_BASE_URL: Backend API URL
- NEXT_PUBLIC_BETTER_AUTH_URL: Authentication service URL

### Backend Configuration
- DATABASE_URL: PostgreSQL connection string
- COHERE_API_KEY: Cohere API key for AI features
- SECRET_KEY: JWT secret key
- ALGORITHM: JWT algorithm
- ACCESS_TOKEN_EXPIRE_MINUTES: Token expiration time

## Deployment Parameters (Helm Values)

### Global Parameters
- image.repository: Docker image repository
- image.tag: Docker image tag
- image.pullPolicy: Image pull policy
- replicaCount: Number of pod replicas

### Frontend Parameters
- frontend.service.port: Frontend service port
- frontend.resources: Resource limits and requests
- frontend.env: Environment variables

### Backend Parameters
- backend.service.port: Backend service port
- backend.resources: Resource limits and requests
- backend.env: Environment variables