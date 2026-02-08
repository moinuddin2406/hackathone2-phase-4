# PowerShell script to validate backend Docker image
Write-Host "Validating backend Docker image..."

# Check if the backend Docker image exists
$imageExists = docker images | Select-String -Pattern "todo-chatbot-backend"

if ($imageExists) {
    Write-Host "SUCCESS: Backend Docker image exists" -ForegroundColor Green
    
    # Show image details
    $imageDetails = docker images | Select-String -Pattern "todo-chatbot-backend"
    Write-Host "Image details: $imageDetails"
    
    # Optionally run a quick test container to verify the image works
    Write-Host "Running a quick test container..."
    try {
        $testContainer = docker run --rm -d --name test-backend todo-chatbot-backend:latest
        Start-Sleep -Seconds 5
        $containerStatus = docker ps | Select-String -Pattern "test-backend"
        
        if ($containerStatus) {
            Write-Host "SUCCESS: Backend container started successfully" -ForegroundColor Green
            # Stop and remove the test container
            docker stop test-backend | Out-Null
        } else {
            Write-Host "WARNING: Backend container failed to start properly" -ForegroundColor Yellow
        }
    } catch {
        Write-Host "WARNING: Failed to run test container" -ForegroundColor Yellow
    }
} else {
    Write-Host "ERROR: Backend Docker image does not exist" -ForegroundColor Red
    exit 1
}

Write-Host "Backend Docker image validation completed" -ForegroundColor Green