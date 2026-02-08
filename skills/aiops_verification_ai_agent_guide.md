# AIOps Verification AI Agent - Cluster Health and Performance Guide

## Overview
This guide explains how to use kubectl-ai and kagent for comprehensive verification of the Cloud Native Todo Chatbot system, including checking pod health, diagnosing failures, verifying scaling, analyzing cluster health, and optimizing resource usage.

## Prerequisites
- kubectl-ai installed and configured
- kagent installed and configured
- Access to the Kubernetes cluster running the Todo Chatbot system
- The Todo Chatbot system deployed in the cluster

## 1. Check Pod Health

### Command: `kubectl-ai check health --namespace todo-chatbot-system`
**Explanation**: Uses kubectl-ai to check the health status of all pods in the todo-chatbot-system namespace.

**Expected Output**:
- List of all pods with their current status
- Health indicators for each pod
- Any pods in error state highlighted

### Command: `kubectl-ai check health --resource pod --name todo-frontend-xxxxx --namespace todo-chatbot-system`
**Explanation**: Checks the health of a specific frontend pod.

### Command: `kubectl-ai check health --resource deployment --name todo-backend --namespace todo-chatbot-system`
**Explanation**: Checks the health of the backend deployment.

## 2. Diagnose Failures

### Command: `kubectl-ai diagnose --namespace todo-chatbot-system --problem-type crashloopbackoff`
**Explanation**: Uses kubectl-ai to diagnose pods stuck in CrashLoopBackOff state.

**Issues Found Example**:
- Pod todo-frontend-7d5c6f8b9c-xyz is in CrashLoopBackOff state
- Root Cause: Insufficient memory allocation (OOMKilled)
- Suggested Fix: Increase memory limit in the deployment

### Command: `kubectl-ai diagnose --namespace todo-chatbot-system --problem-type unready`
**Explanation**: Diagnoses pods that are not becoming ready.

**Issues Found Example**:
- Pod todo-backend-6b4d5e7f8g-abc is not becoming ready
- Root Cause: Liveness probe failing due to slow startup
- Suggested Fix: Increase initial delay in liveness probe

### Command: `kagent analyze --namespace todo-chatbot-system --component backend --duration 1h`
**Explanation**: Uses kagent to analyze the backend component for the past hour.

**Issues Found Example**:
- Increased error rates in backend service
- Root Cause: Database connection pool exhaustion
- Suggested Fix: Increase database connection pool size

## 3. Verify Scaling

### Command: `kubectl-ai check scaling --namespace todo-chatbot-system`
**Explanation**: Verifies that HPA (Horizontal Pod Autoscaler) is working correctly for all deployments.

### Command: `kubectl-ai check scaling --resource hpa --name todo-frontend-hpa --namespace todo-chatbot-system`
**Explanation**: Checks the status of the frontend HPA specifically.

**Issues Found Example**:
- HPA todo-frontend-hpa is not scaling up despite high CPU usage
- Root Cause: Resource requests not set properly
- Suggested Fix: Set appropriate CPU requests for frontend pods

### Command: `kubectl-ai simulate load --namespace todo-chatbot-system --target todo-frontend --duration 5m`
**Explanation**: Simulates load on the frontend to test scaling behavior.

## 4. Analyze Cluster Health

### Command: `kubectl-ai check cluster-health`
**Explanation**: Performs a comprehensive check of the entire cluster health.

**Issues Found Example**:
- Node resource pressure detected on node worker-2
- Root Cause: Uneven pod distribution
- Suggested Fix: Adjust pod affinity/anti-affinity rules

### Command: `kagent cluster-report --components todo-chatbot-system`
**Explanation**: Generates a detailed cluster report focusing on the Todo Chatbot system components.

**Issues Found Example**:
- Network latency between frontend and backend pods
- Root Cause: Pods scheduled on different availability zones
- Suggested Fix: Configure pod topology spread constraints

### Command: `kubectl-ai check events --namespace todo-chatbot-system --recent 50`
**Explanation**: Reviews recent events in the todo-chatbot-system namespace for potential issues.

## 5. Optimize Resource Usage

### Command: `kubectl-ai analyze resources --namespace todo-chatbot-system`
**Explanation**: Analyzes resource usage across all pods in the namespace to identify optimization opportunities.

**Issues Found Example**:
- Frontend pods consistently using only 30% of allocated CPU
- Root Cause: Over-provisioned CPU limits
- Suggested Fix: Reduce CPU limits to optimize resource utilization

### Command: `kagent optimize --namespace todo-chatbot-system --component frontend`
**Explanation**: Uses kagent to suggest optimizations for the frontend component.

**Issues Found Example**:
- Memory usage is consistently low compared to allocated limits
- Root Cause: Conservative memory allocation
- Suggested Fix: Right-size memory limits based on actual usage

### Command: `kubectl-ai check efficiency --namespace todo-chatbot-system`
**Explanation**: Evaluates the overall efficiency of resource usage in the namespace.

## 6. Comprehensive Health Check Script

### Command: `kagent run-checkup --profile todo-chatbot-comprehensive`
**Explanation**: Executes a comprehensive health check profile specifically designed for the Todo Chatbot system.

**Sample Output**:
```
AIOps Verification Report - Todo Chatbot System
==============================================

Health Status:
✓ Frontend deployment healthy (2/2 replicas)
✓ Backend deployment healthy (2/2 replicas)
✗ Database pod has restart count > 5

Performance Issues:
- Backend response time increased by 40% in last hour
- Frontend has occasional timeout errors

Resource Optimization:
- Frontend CPU requests can be reduced by 25%
- Backend memory limits are 40% higher than needed

Recommendations:
1. Investigate database pod restarts (check logs)
2. Review backend performance under load
3. Adjust resource requests/limits for cost optimization
```

## 7. Root Cause Analysis

### Command: `kubectl-ai rca --failure todo-frontend-crash --namespace todo-chatbot-system`
**Explanation**: Performs root cause analysis on a specific failure scenario.

**Sample RCA Output**:
```
Root Cause Analysis: todo-frontend-crash
---------------------------------------
Timeline:
- 14:23:00 - Pod started
- 14:23:15 - Memory usage exceeded limit
- 14:23:16 - Pod terminated with OOMKilled

Contributing Factors:
- High memory usage during initialization
- Memory limit set too low for peak usage
- No memory buffer for garbage collection

Root Cause:
Memory limit insufficient for application's peak memory requirements

Recommended Actions:
1. Increase memory limit to 384Mi
2. Monitor actual memory usage patterns
3. Consider memory profiling of application
```

## 8. Preventive Maintenance

### Command: `kagent schedule --check cluster-health --frequency daily --namespace todo-chatbot-system`
**Explanation**: Schedules daily cluster health checks for the Todo Chatbot system.

### Command: `kubectl-ai predict --resource-pressure --namespace todo-chatbot-system --days 7`
**Explanation**: Predicts potential resource pressure issues in the next 7 days.

## 9. Issue Resolution Workflow

When issues are identified, follow this workflow:

1. **Identify**: Use kubectl-ai or kagent to identify the issue
2. **Analyze**: Perform root cause analysis using appropriate tools
3. **Plan**: Determine the best fix without unnecessary redeployment
4. **Apply**: Apply configuration changes (e.g., resource limits, probe settings)
5. **Verify**: Re-check health to confirm the issue is resolved

## 10. Common Issues and Solutions

### Issue: High CPU Usage
- **Detection**: `kubectl-ai analyze resources`
- **Root Cause**: Inefficient code or high traffic
- **Fix**: Optimize application code or increase CPU limits

### Issue: Memory Pressure
- **Detection**: `kubectl-ai check nodes`
- **Root Cause**: Memory leaks or insufficient limits
- **Fix**: Profile application memory usage or increase limits

### Issue: Network Connectivity Problems
- **Detection**: `kubectl-ai diagnose --problem-type connectivity`
- **Root Cause**: Network policies or DNS issues
- **Fix**: Review network policies and DNS configurations

### Issue: Scaling Not Triggering
- **Detection**: `kubectl-ai check scaling`
- **Root Cause**: Incorrect resource requests or HPA configuration
- **Fix**: Adjust resource requests and HPA settings

## Conclusion

This guide provides a comprehensive approach to using kubectl-ai and kagent for AIOps verification of the Cloud Native Todo Chatbot system. By following these commands and workflows, operators can proactively identify and resolve issues, optimize resource usage, and maintain system health without unnecessary redeployments.