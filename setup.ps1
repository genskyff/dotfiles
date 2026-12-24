$ErrorActionPreference = "Stop"
$PSNativeCommandUseErrorActionPreference = $true

. "$PSScriptRoot/lib/color.ps1"
. "$PSScriptRoot/lib/pkg_list.ps1"

function Invoke-Scoop {
    scoop @args
    if ($LASTEXITCODE -ne 0) {
        error "'scoop $($args[0])' failed"
        exit 1
    }
}

function Add-ScoopBucket {
    param([string]$Name, [string]$Url = "")

    $existing = scoop bucket list | Select-Object -ExpandProperty Name
    if ($existing -notcontains $Name) {
        if ($Url) {
            Invoke-Scoop bucket add $Name $Url
        } else {
            Invoke-Scoop bucket add $Name
        }
    }
}

if (-Not (Get-Command scoop -ErrorAction SilentlyContinue)) {
    info "'scoop' not found. Installing..."
    Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
    Invoke-RestMethod -Uri https://get.scoop.sh | Invoke-Expression
    ok "'scoop' has been installed"
}

info "Installing packages..."
Invoke-Scoop install git
Invoke-Scoop update
Invoke-Scoop install $scoop_main_list

if ($env:CI -ne "true") {
    Add-ScoopBucket extras
    Add-ScoopBucket lemon $scoop_lemon_bucket
    Invoke-Scoop install $scoop_extras_list
    Invoke-Scoop install $scoop_lemon_list
}

if (-Not (Test-Path Env:DF_CONFIG) -And -Not [Console]::IsInputRedirected) {
    warn -n "Apply config files? (y/N): "
    $answer = Read-Host
} elseif ($env:DF_CONFIG -eq "1" -or $env:DF_CONFIG -eq "true") {
    $answer = "y"
} else {
    $answer = "n"
}

if ($answer -eq "y") {
    if (-Not (Get-Command mise -ErrorAction SilentlyContinue)) {
        error "'mise' not found. Cannot apply config files"
        exit 1
    }

    info "Applying config files..."
    $env:MISE_AUTO_ENV = "true"
    mise -C $PSScriptRoot trust -ay
    mise -C $PSScriptRoot dot apply -y
}

ok "All done"
