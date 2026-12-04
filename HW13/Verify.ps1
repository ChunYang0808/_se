# Run from PowerShell: .\Verify.ps1
# Uses the task-local installation when present, otherwise the Lean tools on PATH.
$ErrorActionPreference = 'Stop'
Push-Location $PSScriptRoot
try {
    $taskLocalElan = Join-Path $PSScriptRoot '.tools\elan'
    $taskOriginalPath = $env:PATH
    $taskOriginalElan = $env:ELAN_HOME
    if (Test-Path -LiteralPath (Join-Path $taskLocalElan 'bin\lake.exe')) {
        $env:ELAN_HOME = $taskLocalElan
        $env:PATH = (Join-Path $taskLocalElan 'bin') + ';' + $env:PATH
    }
    $taskLake = (Get-Command lake -ErrorAction Stop).Source
    $taskLean = (Get-Command lean -ErrorAction Stop).Source
    New-Item -ItemType Directory -Path 'verification' -Force | Out-Null
    $taskLog = Join-Path $PSScriptRoot 'verification\verify.log'
    $taskTaipei = [TimeZoneInfo]::FindSystemTimeZoneById('Taipei Standard Time')
    $taskTime = [TimeZoneInfo]::ConvertTimeFromUtc([DateTime]::UtcNow, $taskTaipei)
    "Verification time (Asia/Taipei): $($taskTime.ToString('yyyy-MM-dd HH:mm:ss'))" | Set-Content -LiteralPath $taskLog -Encoding utf8
    "Platform: Windows; PowerShell $($PSVersionTable.PSVersion)" | Tee-Object -FilePath $taskLog -Append
    $taskCommands = @(
        @{ Exe = $taskLean; Args = @('--version'); Label = 'lean --version' },
        @{ Exe = $taskLake; Args = @('--version'); Label = 'lake --version' },
        @{ Exe = $taskLake; Args = @('build'); Label = 'lake build' },
        @{ Exe = $taskLake; Args = @('env', 'lean', 'Week13.lean'); Label = 'lake env lean Week13.lean' }
    )
    foreach ($taskCommand in $taskCommands) {
        "> $($taskCommand.Label)" | Tee-Object -FilePath $taskLog -Append
        $taskArguments = $taskCommand.Args
        & $taskCommand.Exe @taskArguments 2>&1 | Tee-Object -FilePath $taskLog -Append
        $taskExitCode = $LASTEXITCODE
        "Exit code: $taskExitCode" | Tee-Object -FilePath $taskLog -Append
        if ($taskExitCode -ne 0) {
            throw "Verification failed: $($taskCommand.Label) (exit $taskExitCode)"
        }
    }
    'PASS: all recorded commands returned exit code 0.' | Tee-Object -FilePath $taskLog -Append
}
finally {
    $env:PATH = $taskOriginalPath
    $env:ELAN_HOME = $taskOriginalElan
    Pop-Location
}
