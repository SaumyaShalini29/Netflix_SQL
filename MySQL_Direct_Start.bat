@echo off
echo MySQL Direct Start Method
echo =========================
echo.
echo Step 1: Starting MySQL Server directly...
cd "C:\Program Files\MySQL\MySQL Server 8.0\bin"

echo.
echo Starting MySQL without service...
mysqld --console --skip-grant-tables --skip-networking

echo.
echo MySQL is running in safe mode
echo Open another command prompt and run:
echo mysql -u root
echo.
pause