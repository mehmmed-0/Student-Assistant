$ErrorActionPreference = 'Stop'

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$activateScript = Join-Path $scriptDir 'venv\Scripts\Activate.ps1'

Push-Location $scriptDir
try {
    $pythonCommand = 'python'
    $hasVenv = Test-Path $activateScript

    if (-not $hasVenv) {
        Write-Host "[WARN] Virtual environment not found at '$activateScript'. Trying default python from PATH." -ForegroundColor Yellow
    }
    else {
        & $activateScript
        if ($LASTEXITCODE -ne 0) {
            throw "Failed to activate virtual environment at '$activateScript'."
        }
    }

    if (-not (Get-Command $pythonCommand -ErrorAction SilentlyContinue)) {
        throw "Python executable was not found in PATH. Create backend\\venv with 'py -3.13 -m venv venv'."
    }

    & $pythonCommand -m uvicorn app.api:app --host 127.0.0.1 --port 8000 --reload @args
    exit $LASTEXITCODE
}
finally {
    Pop-Location
}

