param(
    [Parameter(Mandatory=$true)]
    [ValidatePattern('^[A-Za-z0-9][A-Za-z0-9._-]*$')]
    [string]$Distribution
)
$ErrorActionPreference = 'Stop'
$wsl = Join-Path $env:SystemRoot 'System32\wsl.exe'
& $wsl -d $Distribution --exec /usr/local/bin/uex --version
if ($LASTEXITCODE -ne 0) { throw 'UeX is not installed in the selected distribution.' }
$shell = New-Object -ComObject WScript.Shell
$desktop = [Environment]::GetFolderPath('DesktopDirectory')
$programs = [Environment]::GetFolderPath('Programs')
$folder = Join-Path $programs 'UeX'
New-Item -ItemType Directory -Path $folder -Force | Out-Null
$modes = [ordered]@{'UeX Desktop'='--win'; 'UeX Fullscreen'='--full'; 'UeX Stop'='--stop'}
foreach ($name in $modes.Keys) {
    foreach ($location in @($desktop, $folder)) {
        $path = Join-Path $location "$name.lnk"
        $shortcut = $shell.CreateShortcut($path)
        $shortcut.TargetPath = $wsl
        $shortcut.Arguments = "-d $Distribution --exec /usr/local/bin/uex $($modes[$name])"
        $shortcut.WorkingDirectory = $env:USERPROFILE
        $shortcut.Description = "UeX - $Distribution"
        $shortcut.Save()
    }
}
Write-Host 'UeX shortcuts created. The launch terminal remains visible for sudo or error messages.'
