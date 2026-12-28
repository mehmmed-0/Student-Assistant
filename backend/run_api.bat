@echo off
setlocal

set "SCRIPT_DIR=%~dp0"
pushd "%SCRIPT_DIR%"

set "VENV_ACTIVATE=%SCRIPT_DIR%venv\Scripts\activate.bat"
set "PYTHON_BIN=python"

if not exist "%VENV_ACTIVATE%" (
    echo [WARN] Virtual environment not found at "%VENV_ACTIVATE%".
    echo [WARN] Trying default Python from PATH...
    goto :run_with_system_python
)

call "%VENV_ACTIVATE%"
set "PYTHON_BIN=python"
goto :run_server

:run_with_system_python
where python >nul 2>nul
if errorlevel 1 (
    echo [ERROR] Python was not found on PATH.
    echo [ERROR] Create backend\venv with:
    echo   py -3.13 -m venv venv
    popd
    exit /b 1
)

:run_server
%PYTHON_BIN% -m uvicorn app.api:app --host 127.0.0.1 --port 8000 --reload %*
set "EXIT_CODE=%ERRORLEVEL%"

popd
exit /b %EXIT_CODE%

