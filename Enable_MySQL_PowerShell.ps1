# MySQL Service Enable करने का PowerShell script
# Administrator के रूप में run करें

try {
    Write-Host "MySQL Service को enable कर रहे हैं..." -ForegroundColor Yellow
    Set-Service -Name "MySQL80" -StartupType Automatic
    Write-Host "Service startup type set to Automatic" -ForegroundColor Green
    
    Write-Host "MySQL Service को start कर रहे हैं..." -ForegroundColor Yellow
    Start-Service -Name "MySQL80"
    Write-Host "MySQL Service successfully started!" -ForegroundColor Green
    
    # Service status check करें
    $service = Get-Service -Name "MySQL80"
    Write-Host "Service Status: $($service.Status)" -ForegroundColor Cyan
    
} catch {
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "कृपया Administrator के रूप में PowerShell चलाएं" -ForegroundColor Yellow
}

Read-Host "Press Enter to continue..."