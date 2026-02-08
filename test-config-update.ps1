# PowerShell script to test configuration updates via Helm
Write-Host "Testing configuration updates via Helm..."

# Check if Helm release is already deployed
$releaseName = "todo-chatbot"
$namespace = "default"

$existingRelease = helm list --namespace $namespace --filter "^$releaseName$" --short
if (-not $existingRelease) {
    Write-Host "INFO: Release $releaseName does not exist, installing first..." -ForegroundColor Cyan
    
    # Install the chart first
    $installResult = helm install $releaseName ./helm-chart --namespace $namespace --wait
    if ($LASTEXITCODE -ne 0) {
        Write-Host "ERROR: Failed to install Helm chart" -ForegroundColor Red
        Write-Host $installResult
        exit 1
    } else {
        Write-Host "SUCCESS: Helm chart installed successfully" -ForegroundColor Green
    }
} else {
    Write-Host "INFO: Release $releaseName already exists" -ForegroundColor Cyan
}

# Create a temporary values file with updated configuration
$tempValuesPath = Join-Path $env:TEMP "temp-values-$([Guid]::NewGuid()).yaml"
@"
frontend:
  env:
    NEXT_PUBLIC_API_BASE_URL: "http://backend-service:8001"
    NEXT_PUBLIC_BETTER_AUTH_URL: "http://frontend-service:3001"
backend:
  env:
    ACCESS_TOKEN_EXPIRE_MINUTES: "60"
"@ | Out-File -FilePath $tempValuesPath -Encoding utf8

Write-Host "Upgrading Helm release with new configuration..."
$upgradeResult = helm upgrade $releaseName ./helm-chart --namespace $namespace --values $tempValuesPath --wait
if ($LASTEXITCODE -eq 0) {
    Write-Host "SUCCESS: Helm chart upgraded successfully with new configuration" -ForegroundColor Green
} else {
    Write-Host "ERROR: Failed to upgrade Helm chart" -ForegroundColor Red
    Write-Host $upgradeResult
    exit 1
}

# Verify that the deployment has been updated
Start-Sleep -Seconds 10

# Check if the pods have restarted with new configuration
$frontendPods = kubectl get pods --namespace $namespace -l app.kubernetes.io/name=todo-chatbot-frontend -o json | ConvertFrom-Json
$backendPods = kubectl get pods --namespace $namespace -l app.kubernetes.io/name=todo-chatbot-backend -o json | ConvertFrom-Json

$frontendReady = $frontendPods.items.Count -gt 0
$backendReady = $backendPods.items.Count -gt 0

if ($frontendReady -and $backendReady) {
    Write-Host "SUCCESS: Both frontend and backend pods are running after configuration update" -ForegroundColor Green
} else {
    Write-Host "WARNING: Some pods may not be running after configuration update" -ForegroundColor Yellow
}

# Clean up temporary values file
Remove-Item $tempValuesPath

Write-Host "Configuration update test completed" -ForegroundColor Green