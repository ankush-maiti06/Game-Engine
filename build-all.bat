@ECHO OFF
REM Build Everything

FOR /F "usebackq tokens=*" %%i IN (`"%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe" -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath`) DO (
    SET VS_PATH=%%i
)

IF NOT DEFINED VS_PATH (
    ECHO Error: Visual Studio C++ Build Tools not found. Install the "Desktop development with C++" workload in Visual Studio Installer.
    EXIT /B 1
)

CALL "%VS_PATH%\VC\Auxiliary\Build\vcvars64.bat"

ECHO "Building everything..."

PUSHD engine
CALL build.bat
POPD
IF %ERRORLEVEL% NEQ 0 (echo Error:%ERRORLEVEL% && exit)

PUSHD testbed
CALL build.bat
POPD
IF %ERRORLEVEL% NEQ 0 (echo Error:%ERRORLEVEL% && exit)

ECHO "All assemblies built successfully."