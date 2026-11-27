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
  serve           Serve the site with live reload (default port: 4000)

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

    $pipx = Get-Command -Name pipx -CommandType Application -ErrorAction SilentlyContinue
    if (-not $pipx) {
        throw 'Install pipx and make sure it is on PATH to run the preview.'
    }

    Write-Host "Preview: http://127.0.0.1:$Port/"
     #& $pipx.Source run livereload --host 127.0.0.1 --port $Port --wait 2 $PSScriptRoot
    & $pipx.Source run livereload --host 127.0.0.1 --port $Port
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
