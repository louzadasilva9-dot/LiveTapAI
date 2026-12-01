@echo off
chcp 65001 >nul
setlocal
title LiveTapAI - Gerar APK
cd /d "%~dp0"

echo ==========================================
echo       LIVETAPAI - GERADOR DE APK
echo ==========================================
echo.

where java >nul 2>&1
if errorlevel 1 (
  echo ERRO: Java/JDK 17 nao encontrado.
  echo Instale o JDK 17 e tente novamente.
  goto instrucoes
)

where gradle >nul 2>&1
if errorlevel 1 (
  echo ERRO: Gradle nao encontrado no PATH.
  echo O ZIP original nao inclui gradlew.bat nem gradle-wrapper.jar.
  goto instrucoes
)

echo Compilando APK...
call gradle assembleDebug --no-daemon
if errorlevel 1 (
  echo FALHA: veja os erros de compilacao acima.
  pause
  exit /b 1
)

set APK=app\build\outputs\apk\debug\app-debug.apk
if not exist "%APK%" (
  echo ERRO: o APK nao foi encontrado.
  pause
  exit /b 1
)
copy /Y "%APK%" "LiveTapAI.apk" >nul
echo APK GERADO: %CD%\LiveTapAI.apk
echo Transfira LiveTapAI.apk para o Android e abra para instalar.
pause
exit /b 0

:instrucoes
echo Consulte COMO-GERAR-APK.txt para gerar gratuitamente pelo GitHub Actions.
pause
exit /b 1
