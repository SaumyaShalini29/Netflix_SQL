# MySQL Root Password Reset Script
# Administrator PowerShell में run करें

$newPassword = "newpassword123"  # यहाँ अपना नया password डालें

try {
    Write-Host "MySQL Service को stop कर रहे हैं..." -ForegroundColor Yellow
    Stop-Service -Name "MySQL80" -Force
    
    Write-Host "Password reset file बना रहे हैं..." -ForegroundColor Yellow
    $resetFile = "$env:TEMP\mysql-reset.sql"
    $resetContent = @"
ALTER USER 'root'@'localhost' IDENTIFIED BY '$newPassword';
FLUSH PRIVILEGES;
"@
    $resetContent | Out-File -FilePath $resetFile -Encoding UTF8
    
    Write-Host "MySQL को safe mode में start कर रहे हैं..." -ForegroundColor Yellow
    $mysqlPath = "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysqld.exe"
    $configPath = "C:\ProgramData\MySQL\MySQL Server 8.0\my.ini"
    
    # Safe mode में MySQL start करें
    Start-Process -FilePath $mysqlPath -ArgumentList "--defaults-file=`"$configPath`"", "--init-file=`"$resetFile`"", "--skip-grant-tables" -WindowStyle Hidden
    
    Start-Sleep -Seconds 10
    
    Write-Host "Password reset हो गया! नया password: $newPassword" -ForegroundColor Green
    Write-Host "MySQL Service को normal mode में restart कर रहे हैं..." -ForegroundColor Yellow
    
    # MySQL process को kill करें
    Get-Process -Name "mysqld" -ErrorAction SilentlyContinue | Stop-Process -Force
    
    # Normal service start करें
    Start-Service -Name "MySQL80"
    
    Write-Host "Password reset complete! अब MySQL Workbench में इस password से connect करें: $newPassword" -ForegroundColor Green
    
} catch {
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
}

Read-Host "Press Enter to continue..."