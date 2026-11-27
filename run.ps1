#!/usr/bin/env pwsh

param(
    [Parameter(Position = 0)]
    [string]$Command = '--help',

    [ValidateRange(1, 65535)]
    [int]$Port = 4000,

    [Alias('h', '-help')]
    [switch]$Help
)

#------------------------------------------------------------------------------
# METADATA AND HELP
#------------------------------------------------------------------------------

$program = $MyInvocation.MyCommand.Name
$helpText = @"
Usage: ./$program [command] [-Port <port>]

Commands:
  serve           Serve the site locally (default port: 4000)

Options:
  --help, -Help   Show this help

Examples:
  ./$program serve
  ./$program serve -Port 8080
"@

#------------------------------------------------------------------------------
# FUNCTIONS
#------------------------------------------------------------------------------

function Invoke-Serve {
    param([int]$Port)

    $url = "http://127.0.0.1:$Port/"
    $pythonCommands = Get-Command -Name py, python3, python -CommandType Application -ErrorAction SilentlyContinue

    foreach ($python in $pythonCommands) {
        $launcherArgs = @()
        if ($python.Name -in 'py', 'py.exe') {
            $launcherArgs = @('-3')
        }

        $version = & $python.Source @launcherArgs --version 2>$null
        if ($LASTEXITCODE -eq 0 -and $version -match '^Python 3\.') {
            Write-Host "Preview (Python): $url"
            & $python.Source @launcherArgs -m http.server $Port --bind 127.0.0.1 --directory $PSScriptRoot
            return
        }
    }

    $docker = Get-Command -Name docker -CommandType Application -ErrorAction SilentlyContinue
    if (-not $docker) {
        throw 'Install Python 3 or Docker to run the preview.'
    }

    # Bind to all container interfaces so Docker can forward the loopback port.
    $dockerArgs = @(
        'run', '--rm', '--init'
        '--publish', "127.0.0.1:${Port}:8000"
        '--volume', "${PSScriptRoot}:/preview:ro"
        'python:3-alpine'
        'python', '-m', 'http.server', '8000', '--bind', '0.0.0.0', '--directory', '/preview'
    )
    Write-Host "Preview (Docker): $url"
    & $docker.Source @dockerArgs
}

#------------------------------------------------------------------------------
# ENTRYPOINT
#------------------------------------------------------------------------------

if ($Help) {
    $Command = '--help'
}

switch ($Command) {
    '--help' {
        Write-Output $helpText
        exit 0
    }
    'serve' {
        $timer = [System.Diagnostics.Stopwatch]::StartNew()
        try {
            Invoke-Serve -Port $Port
            exit $LASTEXITCODE
        } finally {
            Write-Host ('Elapsed: {0}' -f $timer.Elapsed.ToString('c'))
        }
    }
    default {
        Write-Error "Unknown command: $Command. Run ./$program --help."
        exit 1
    }
}
