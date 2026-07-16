param(
    [string[]] $Skill = @("all"),
    [string] $TargetRoot = "",
    [string] $Repo = "https://github.com/maliang/trixmore-skill",
    [string] $Ref = "main"
)

$ErrorActionPreference = "Stop"

$tempRoot = Join-Path ([System.IO.Path]::GetTempPath()) ("trixmore-skill-" + [System.Guid]::NewGuid().ToString("N"))
$zipPath = Join-Path $tempRoot "source.zip"
$extractPath = Join-Path $tempRoot "source"

New-Item -ItemType Directory -Force -Path $tempRoot | Out-Null

try {
    $archiveUrl = "$Repo/archive/refs/heads/$Ref.zip"
    Invoke-WebRequest -Uri $archiveUrl -OutFile $zipPath
    Expand-Archive -Path $zipPath -DestinationPath $extractPath -Force

    $repoRoot = Get-ChildItem -Path $extractPath -Directory | Select-Object -First 1
    if (-not $repoRoot) {
        throw "Unable to locate extracted repository root."
    }

    $installer = Join-Path $repoRoot.FullName "scripts\install-codex.ps1"
    if (-not (Test-Path $installer)) {
        throw "Unable to locate installer: $installer"
    }

    & powershell -ExecutionPolicy Bypass -File $installer -Skill $Skill -TargetRoot $TargetRoot
}
finally {
    Remove-Item -LiteralPath $tempRoot -Recurse -Force -ErrorAction SilentlyContinue
}
