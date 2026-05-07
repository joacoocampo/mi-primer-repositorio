@echo off
chcp 65001 >nul
:MENU
cls
echo ============================================
echo     HERRAMIENTA DE DIAGNOSTICO DE RED
echo ============================================
echo.
echo  [1] Verificacion de Bucle Local (Loopback)
echo  [2] Obtener IP de la placa
echo  [3] Prueba de Conectividad Estandar
echo  [4] Monitoreo Continuo (-t)
echo  [5] Definir Cantidad de Paquetes (-n)
echo  [6] Prueba de Carga (-l)
echo  [7] Resolucion de Nombres (-a)
echo  [0] Salir
echo.
set /p opcion=Selecciona una opcion: 

if "%opcion%"=="1" goto LOOPBACK
if "%opcion%"=="2" goto IPCONFIG
if "%opcion%"=="3" goto CONECTIVIDAD
if "%opcion%"=="4" goto CONTINUO
if "%opcion%"=="5" goto PAQUETES
if "%opcion%"=="6" goto CARGA
if "%opcion%"=="7" goto RESOLUCION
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

:SALIR
exit
