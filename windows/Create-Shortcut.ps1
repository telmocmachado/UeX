param(
    [Parameter(Mandatory=$true)]
    [ValidatePattern('^[A-Za-z0-9][A-Za-z0-9._-]*$')]
    [string]$Distribution,
    [Parameter(Mandatory=$true)]
    [ValidatePattern('^[A-Za-z0-9_][A-Za-z0-9_.-]*[$]?$')]
    [string]$LinuxUser,
    [switch]$Remove
)
$ErrorActionPreference = 'Stop'
$wsl = Join-Path $env:SystemRoot 'System32\wsl.exe'
$shell = New-Object -ComObject WScript.Shell
$desktop = [Environment]::GetFolderPath('DesktopDirectory')
$programs = [Environment]::GetFolderPath('Programs')
$folder = Join-Path $programs 'UeX'
if (-not $desktop -or -not $programs) { throw 'Windows shortcut directories unavailable.' }
$modes = [ordered]@{'Desktop'='--win'; 'Fullscreen'='--full'; 'Stop'='--stop'}
if (-not $Remove) {
    & $wsl -d $Distribution -u $LinuxUser --exec /usr/bin/test -x /usr/local/bin/uex
    if ($LASTEXITCODE -ne 0) { throw 'UeX is not installed for the selected distribution.' }
    New-Item -ItemType Directory -Path $folder -Force | Out-Null
}
foreach ($mode in $modes.Keys) {
    $name = "UeX $mode ($Distribution - $LinuxUser)"
    $arguments = "-d $Distribution -u $LinuxUser --exec /usr/local/bin/uex $($modes[$mode])"
    foreach ($location in @($desktop, $folder)) {
        $path = Join-Path $location "$name.lnk"
        if (Test-Path -LiteralPath $path) {
            $existing = $shell.CreateShortcut($path)
            if ($existing.TargetPath -ne $wsl -or $existing.Arguments -cne $arguments) {
                Write-Warning "Skipping unrelated shortcut: $path"
                continue
            }
            if ($Remove) { Remove-Item -LiteralPath $path; continue }
        }
        if ($Remove) { continue }
        $shortcut = $shell.CreateShortcut($path)
        $shortcut.TargetPath = $wsl
        $shortcut.Arguments = $arguments
        $shortcut.WorkingDirectory = $env:USERPROFILE
        $shortcut.Description = "UeX - $Distribution - $LinuxUser"
        $shortcut.Save()
    }
}
if ($Remove) { Write-Host 'UeX shortcut removal finished.' }
else { Write-Host 'UeX shortcut creation finished. The terminal remains visible for sudo or errors.' }
