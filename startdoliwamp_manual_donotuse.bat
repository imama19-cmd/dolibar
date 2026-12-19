@echo off
REM -----------------------------------------------------
REM Run this script only if you have problem to run
REM Apache and Mysql as service. This can occurs when
REM Microsoft add bugs in service packs that prevents
REM servers ran as a service to launch.
REM -----------------------------------------------------

echo Running Apache as user process (this process does not return so we use "start")
start c:/dolibarr\bin\apache\apache2.4.65\bin\httpd.exe -f conf\httpd.conf

echo

echo Running Mysql as user process (this process does not return so we use "start")
REM start c:/dolibarr\bin\mysql\mysql11.4.9\bin\mysqld-nt.exe --defaults-file=c:/dolibarr\bin\mysql\mysql11.4.9\my.ini --console
REM start c:/dolibarr\bin\mysql\mysql11.4.9\bin\mysqld.exe --defaults-file=c:/dolibarr\bin\mysql\mysql11.4.9\my.ini --console
start c:/dolibarr\bin\mariadb\mariadb11.4.9\bin\mysqld.exe --defaults-file=c:/dolibarr\bin\mariadb\mariadb11.4.9\my.ini --console

pause
