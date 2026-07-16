param(
    [string[]] $Skill = @("all"),
    [string] $TargetRoot = ""
)

$ErrorActionPreference = "Stop"

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$skillsRoot = Split-Path -Parent $scriptDir
$available = @("lartrix", "thinkrix", "trix", "vschema-ui")

if ([string]::IsNullOrWhiteSpace($TargetRoot)) {
    if ($env:CODEX_HOME) {
        $TargetRoot = Join-Path $env:CODEX_HOME "skills"
    } else {
        $TargetRoot = Join-Path $HOME ".codex\skills"
    }
}

$requested = @()
foreach ($item in $Skill) {
    if ($item -eq "all") {
        $requested = $available
        break
    }

    $requested += $item
}

New-Item -ItemType Directory -Force -Path $TargetRoot | Out-Null

foreach ($name in $requested) {
    if ($available -notcontains $name) {
        throw "Unknown skill '$name'. Available: $($available -join ', ')"
    }

    $source = Join-Path $skillsRoot $name
    $target = Join-Path $TargetRoot $name

    New-Item -ItemType Directory -Force -Path $target | Out-Null
    Copy-Item -Path (Join-Path $source "*") -Destination $target -Recurse -Force
    Write-Host "Installed $name -> $target"
}
