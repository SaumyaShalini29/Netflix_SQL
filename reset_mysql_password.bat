@echo off
echo Stopping MySQL Service...
net stop MySQL80

echo Creating temporary MySQL configuration...
echo [mysqld] > "%TEMP%\mysql-init.txt"
echo skip-grant-tables >> "%TEMP%\mysql-init.txt"
echo skip-networking >> "%TEMP%\mysql-init.txt"

echo Starting MySQL in safe mode...
"C:\Program Files\MySQL\MySQL Server 8.0\bin\mysqld.exe" --defaults-file="C:\ProgramData\MySQL\MySQL Server 8.0\my.ini" --init-file="%TEMP%\mysql-init.txt" --console

pause