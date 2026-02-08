# PowerShell script to verify pod status
Write-Host "Checking pod status..."

# Get all pods in all namespaces
$kubernetesPods = kubectl get pods --all-namespaces

# Display the pods
Write-Host $kubernetesPods

# Check if there are any pods in CrashLoopBackOff or Error state
$problematicPods = kubectl get pods --all-namespaces | Select-String -Pattern "CrashLoopBackOff|Error|Pending"

if ($problematicPods) {
    Write-Host "WARNING: Found problematic pods:" -ForegroundColor Red
    Write-Host $problematicPods
    exit 1
} else {
    Write-Host "SUCCESS: All pods are running properly" -ForegroundColor Green
    exit 0
}