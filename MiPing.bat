@echo off
chcp 65001 >nul

:MENU
cls
echo ============================================
echo     HERRAMIENTA DE DIAGNOSTICO DE RED
echo ============================================
echo.
echo  [1] Verificacion de Bucle Local (Loopback)
echo  [2] Ver configuracion IP (IPCONFIG)
echo  [3] Ver configuracion IP detallada (IPCONFIG /ALL)
echo  [4] Prueba de Conectividad Estandar
echo  [5] Monitoreo Continuo (-t)
echo  [6] Definir Cantidad de Paquetes (-n)
echo  [7] Prueba de Carga (-l)
echo  [8] Resolucion de Nombres (-a)
echo  [9] Consulta DNS con NSLOOKUP
echo  [10] Rastreo de Ruta con TRACERT
echo  [0] Salir
echo.

set /p opcion=Selecciona una opcion: 

if "%opcion%"=="1" goto LOOPBACK
if "%opcion%"=="2" goto IPCONFIG
if "%opcion%"=="3" goto IPCONFIGALL
if "%opcion%"=="4" goto CONECTIVIDAD
if "%opcion%"=="5" goto CONTINUO
if "%opcion%"=="6" goto PAQUETES
if "%opcion%"=="7" goto CARGA
if "%opcion%"=="8" goto RESOLUCION
if "%opcion%"=="9" goto NSLOOKUP
if "%opcion%"=="10" goto TRACERT
if "%opcion%"=="0" goto SALIR

echo Opcion invalida. Intenta de nuevo.
pause
goto MENU

:LOOPBACK
cls
ping 127.0.0.1
pause
goto MENU

:IPCONFIG
cls
ipconfig
pause
goto MENU

:IPCONFIGALL
cls
ipconfig /all
pause
goto MENU

:CONECTIVIDAD
cls
set /p url=Ingresa la URL o IP: 
ping %url%
pause
goto MENU

:CONTINUO
cls
set /p url=Ingresa la URL o IP: 
ping -t %url%
pause
goto MENU

:PAQUETES
cls
set /p url=Ingresa la URL o IP: 
ping -n 10 %url%
pause
goto MENU

:CARGA
cls
set /p url=Ingresa la URL o IP: 
ping -l 1000 %url%
pause
goto MENU

:RESOLUCION
cls
set /p ip=Ingresa una direccion IP: 
ping -a %ip%
pause
goto MENU

:NSLOOKUP
cls
set /p dominio=Ingresa un dominio o IP: 
nslookup %dominio%
pause
goto MENU

:TRACERT
cls
set /p destino=Ingresa una URL o IP: 
tracert %destino%
pause
goto MENU

:SALIR
exit
