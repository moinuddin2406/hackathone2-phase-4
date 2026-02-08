# PowerShell script to validate frontend Docker image
Write-Host "Validating frontend Docker image..."

# Check if the frontend Docker image exists
$imageExists = docker images | Select-String -Pattern "todo-chatbot-frontend"

if ($imageExists) {
    Write-Host "SUCCESS: Frontend Docker image exists" -ForegroundColor Green
    
    # Show image details
    $imageDetails = docker images | Select-String -Pattern "todo-chatbot-frontend"
    Write-Host "Image details: $imageDetails"
    
    # Optionally run a quick test container to verify the image works
    Write-Host "Running a quick test container..."
    try {
        $testContainer = docker run --rm -d --name test-frontend todo-chatbot-frontend:latest
        Start-Sleep -Seconds 5
        $containerStatus = docker ps | Select-String -Pattern "test-frontend"
        
        if ($containerStatus) {
            Write-Host "SUCCESS: Frontend container started successfully" -ForegroundColor Green
            # Stop and remove the test container
            docker stop test-frontend | Out-Null
        } else {
            Write-Host "WARNING: Frontend container failed to start properly" -ForegroundColor Yellow
        }
    } catch {
        Write-Host "WARNING: Failed to run test container" -ForegroundColor Yellow
    }
} else {
    Write-Host "ERROR: Frontend Docker image does not exist" -ForegroundColor Red
    exit 1
}

Write-Host "Frontend Docker image validation completed" -ForegroundColor Green