# API Contract: Todo AI Chatbot Backend API

## Overview
This document describes the API contract for the Todo AI Chatbot backend service that will be deployed to Kubernetes.

## Base URL
`http://todo-backend-service:8000` (internal Kubernetes service URL)

## Endpoints

### Authentication

#### POST /auth/token
Obtain JWT token for authentication

- **Request**:
  - Headers: `Content-Type: application/x-www-form-urlencoded`
  - Body: `username={email}&password={password}`
  
- **Response**:
  - 200: `{ "access_token": "token", "token_type": "bearer" }`
  - 401: Unauthorized

#### POST /auth/register
Register a new user

- **Request**:
  - Headers: `Content-Type: application/json`
  - Body: `{ "email": "user@example.com", "password": "securePassword" }`
  
- **Response**:
  - 200: `{ "id": 1, "email": "user@example.com" }`
  - 400: Bad Request

### Tasks

#### GET /tasks
Retrieve all tasks for the authenticated user

- **Request**:
  - Headers: `Authorization: Bearer {token}`
  
- **Response**:
  - 200: Array of task objects
  - 401: Unauthorized

#### POST /tasks
Create a new task

- **Request**:
  - Headers: `Authorization: Bearer {token}`
  - Body: `{ "title": "Task title", "description": "Task description", "completed": false }`
  
- **Response**:
  - 201: Created task object
  - 401: Unauthorized

#### PUT /tasks/{id}
Update a task

- **Request**:
  - Headers: `Authorization: Bearer {token}`
  - Body: `{ "title": "Updated title", "description": "Updated description", "completed": true }`
  
- **Response**:
  - 200: Updated task object
  - 401: Unauthorized
  - 404: Task not found

#### DELETE /tasks/{id}
Delete a task

- **Request**:
  - Headers: `Authorization: Bearer {token}`
  
- **Response**:
  - 204: No content
  - 401: Unauthorized
  - 404: Task not found

## Kubernetes Service Configuration

### Backend Service
- **Name**: `todo-backend-service`
- **Port**: 8000
- **Target Port**: 8000
- **Type**: ClusterIP (internal communication)

### Frontend Service
- **Name**: `todo-frontend-service`
- **Port**: 3000
- **Target Port**: 3000
- **Type**: NodePort (external access)