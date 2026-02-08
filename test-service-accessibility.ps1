# PowerShell script to test service accessibility
Write-Host "Testing service accessibility..."

# Get all services
$services = kubectl get svc --all-namespaces
Write-Host $services

# Get service endpoints
$endpoints = kubectl get endpoints --all-namespaces
Write-Host $endpoints

# Try to access the frontend service if it exists
$frontendService = kubectl get svc todo-chatbot-frontend -o json 2>$null
if ($frontendService) {
    # Get the service details
    $svcDetails = kubectl get svc todo-chatbot-frontend -o yaml
    Write-Host "Frontend service details:" $svcDetails
    
    # Get the external IP or NodePort
    $externalIP = $(kubectl get svc todo-chatbot-frontend -o jsonpath='{.spec.clusterIP}')
    $port = $(kubectl get svc todo-chatbot-frontend -o jsonpath='{.spec.ports[0].port}')
    
    Write-Host "Attempting to connect to frontend service at $externalIP`:$port"
    
    # Test connection to the service
    try {
        $connectionTest = Test-NetConnection -ComputerName $externalIP -Port $port -WarningAction SilentlyContinue
        if ($connectionTest.TcpTestSucceeded) {
            Write-Host "SUCCESS: Frontend service is accessible" -ForegroundColor Green
        } else {
            Write-Host "WARNING: Frontend service is not accessible" -ForegroundColor Yellow
        }
    } catch {
        Write-Host "INFO: Could not test connection directly (may be running inside cluster)" -ForegroundColor Cyan
    }
} else {
    Write-Host "INFO: Frontend service not found, may not be deployed yet" -ForegroundColor Yellow
}

# Try to access the backend service if it exists
$backendService = kubectl get svc todo-chatbot-backend -o json 2>$null
if ($backendService) {
    # Get the service details
    $svcDetails = kubectl get svc todo-chatbot-backend -o yaml
    Write-Host "Backend service details:" $svcDetails
    
    # Get the cluster IP and port
    $externalIP = $(kubectl get svc todo-chatbot-backend -o jsonpath='{.spec.clusterIP}')
    $port = $(kubectl get svc todo-chatbot-backend -o jsonpath='{.spec.ports[0].port}')
    
    Write-Host "Attempting to connect to backend service at $externalIP`:$port"
    
    # Test connection to the service
    try {
        $connectionTest = Test-NetConnection -ComputerName $externalIP -Port $port -WarningAction SilentlyContinue
        if ($connectionTest.TcpTestSucceeded) {
            Write-Host "SUCCESS: Backend service is accessible" -ForegroundColor Green
        } else {
            Write-Host "WARNING: Backend service is not accessible" -ForegroundColor Yellow
        }
    } catch {
        Write-Host "INFO: Could not test connection directly (may be running inside cluster)" -ForegroundColor Cyan
    }
} else {
    Write-Host "INFO: Backend service not found, may not be deployed yet" -ForegroundColor Yellow
}

Write-Host "Service accessibility test completed" -ForegroundColor Green