@echo off
setlocal

set "PROJECT=C:\MASM\MASM611\BIN\asm\juego"
set "ML_TOOL=C:\MASM\MASM611\BIN\ML.EXE"
set "DOSBOX=C:\Program Files (x86)\DOSBox-0.74-3\DOSBox.exe"

if not exist "%ML_TOOL%" (
    echo Error: no se encontro ML.EXE en "%ML_TOOL%"
    exit /b 1
)

if not exist "%DOSBOX%" (
    echo Error: no se encontro DOSBox.exe en "%DOSBOX%"
    exit /b 1
)

pushd "%PROJECT%" || exit /b 1

echo Ensamblando space.asm con ML.EXE...
"C:\MASM\MASM611\BIN\ML.EXE" /c space.asm
if errorlevel 1 (
    echo Error: ML.EXE no pudo ensamblar space.asm.
    popd
    exit /b 1
)

if not exist "space.obj" (
    echo Error: ML.EXE termino, pero no creo space.obj.
    popd
    exit /b 1
)

del /q "space.exe" >nul 2>&1

echo Enlazando space.obj con LINK.EXE dentro de DOSBox...
"%DOSBOX%" -c "mount c C:\MASM\MASM611" -c "c:" -c "cd \BIN\asm\juego" -c "\BIN\LINK space.obj,space.exe,space.map,,;" -c "pause" -c "exit"

if not exist "space.exe" (
    echo Error: LINK.EXE no creo space.exe. Revisa la ventana de DOSBox.
    popd
    exit /b 1
)

echo Compilacion completa: space.exe creado.

if /i "%~1"=="run" (
    echo Iniciando space.exe...
    "%DOSBOX%" -c "mount c C:\MASM\MASM611" -c "c:" -c "cd \BIN\asm\juego" -c "space.exe"
)

popd
exit /b 0
