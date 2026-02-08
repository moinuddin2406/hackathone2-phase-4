# PowerShell script to validate Helm chart
Write-Host "Validating Helm chart..."

# Check if Helm is installed
$helmVersion = helm version --short
if ($helmVersion) {
    Write-Host "Helm is installed: $helmVersion" -ForegroundColor Green
} else {
    Write-Host "ERROR: Helm is not installed" -ForegroundColor Red
    exit 1
}

# Navigate to the helm chart directory
Set-Location helm-chart

# Validate the chart syntax
Write-Host "Validating chart syntax..."
$lintResult = helm lint .
if ($LASTEXITCODE -eq 0) {
    Write-Host "SUCCESS: Chart syntax is valid" -ForegroundColor Green
} else {
    Write-Host "ERROR: Chart syntax validation failed" -ForegroundColor Red
    Write-Host $lintResult
    exit 1
}

# Template the chart to verify it generates valid Kubernetes manifests
Write-Host "Templating chart to verify Kubernetes manifests..."
$templateResult = helm template test-release . --namespace default
if ($LASTEXITCODE -eq 0) {
    Write-Host "SUCCESS: Chart templates correctly to Kubernetes manifests" -ForegroundColor Green
} else {
    Write-Host "ERROR: Chart template validation failed" -ForegroundColor Red
    Write-Host $templateResult
    exit 1
}

# Check if the generated manifests are valid Kubernetes resources
$tempDir = Join-Path $env:TEMP "helm-validate-$([Guid]::NewGuid())"
mkdir $tempDir | Out-Null
$templateResult | Out-File "$tempDir\manifests.yaml"

# Try to validate the manifests with kubectl
$validationResult = kubectl apply --dry-run=client -f "$tempDir\manifests.yaml" 2>&1
if ($LASTEXITCODE -eq 0) {
    Write-Host "SUCCESS: Generated manifests are valid Kubernetes resources" -ForegroundColor Green
} else {
    Write-Host "WARNING: Some manifests may have validation issues" -ForegroundColor Yellow
    Write-Host $validationResult
}

# Clean up
Remove-Item $tempDir -Recurse -Force

Write-Host "Helm chart validation completed successfully" -ForegroundColor Green