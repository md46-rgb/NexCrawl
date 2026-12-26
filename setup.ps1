# NexCrawl setup for Windows PowerShell: installs the official Obscura release.
#
#   irm https://raw.githubusercontent.com/md46-rgb/NexCrawl/main/setup.ps1 | iex
#
# No administrator rights needed. Works in Windows PowerShell 5.1 and PowerShell 7.
# Options (environment variables):
#   OBSCURA_INSTALL_DIR   where to put the programs (default: %LOCALAPPDATA%\NexCrawl\bin)
#   OBSCURA_RELEASE_URL   where to download from (default: latest Obscura release)
#   OBSCURA_NO_PATH=1     do not change your PATH

& {
    Set-StrictMode -Version 2
    $ErrorActionPreference = 'Stop'
    $ProgressPreference = 'SilentlyContinue'   # the progress bar makes 5.1 downloads very slow

    function Add-ToUserPath([string]$Dir) {
        # Read the raw value, so entries such as %USERPROFILE%\bin stay as they are.
        $key = [Microsoft.Win32.Registry]::CurrentUser.OpenSubKey('Environment', $true)
        try {
            $raw = [string]$key.GetValue('Path', '', 'DoNotExpandEnvironmentNames')
            $entries = @($raw -split ';' | Where-Object { $_ })
            $known = @($entries | ForEach-Object { [Environment]::ExpandEnvironmentVariables($_).TrimEnd('\') })
            if ($known -contains $Dir.TrimEnd('\')) { return }
            $key.SetValue('Path', (($entries + $Dir) -join ';'), 'ExpandString')
        } finally {
            $key.Close()
        }
        # Changing any variable this way tells Windows to reload them for new windows.
        [Environment]::SetEnvironmentVariable('NEXCRAWL_SETUP', '1', 'User')
        [Environment]::SetEnvironmentVariable('NEXCRAWL_SETUP', $null, 'User')
    }

    if ($env:OS -ne 'Windows_NT') { throw 'This script is for Windows. On Linux, macOS or Android use setup.sh.' }
    if (-not [Environment]::Is64BitOperatingSystem) { throw 'Obscura needs 64-bit Windows.' }

    $url = $env:OBSCURA_RELEASE_URL
    if (-not $url) { $url = 'https://github.com/h4ckf0r0day/obscura/releases/latest/download' }
    $dir = $env:OBSCURA_INSTALL_DIR
    if (-not $dir) { $dir = Join-Path $env:LOCALAPPDATA 'NexCrawl\bin' }
    $file = 'obscura-x86_64-windows.zip'
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

    $tmp = Join-Path ([IO.Path]::GetTempPath()) ('nexcrawl-' + [Guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $tmp | Out-Null
    try {
        Write-Host "Downloading $file (about 70 MB)..."
        $zip = Join-Path $tmp $file
        $sums = Join-Path $tmp 'SHA256SUMS'
        Invoke-WebRequest -UseBasicParsing -Uri "$url/$file" -OutFile $zip
        Invoke-WebRequest -UseBasicParsing -Uri "$url/SHA256SUMS" -OutFile $sums

        $want = @(Get-Content $sums | ForEach-Object { , ($_ -split '\s+\*?', 2) } |
            Where-Object { $_.Count -eq 2 -and $_[1] -eq $file } | ForEach-Object { $_[0] })
        if ($want.Count -ne 1) { throw "No checksum listed for $file." }
        if ((Get-FileHash $zip -Algorithm SHA256).Hash -ne $want[0]) {
            throw 'The checksum does not match, so nothing was installed.'
        }

        $new = Join-Path $tmp 'new'
        Expand-Archive -Path $zip -DestinationPath $new
        & (Join-Path $new 'obscura.exe') --version | Out-Null
        if ($LASTEXITCODE -ne 0) { throw 'The program does not run on this computer.' }

        New-Item -ItemType Directory -Force -Path $dir | Out-Null
        try {
            Copy-Item -Path (Join-Path $new '*') -Destination $dir -Force
        } catch {
            throw "Could not copy to $dir. Close any running obscura and try again. ($($_.Exception.Message))"
        }
    } finally {
        Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue
    }
    Write-Host "Installed to $dir"

    if ($env:OBSCURA_NO_PATH -ne '1') {
        Add-ToUserPath $dir
        if (($env:Path -split ';') -notcontains $dir) { $env:Path = "$env:Path;$dir" }
        Write-Host 'Added to your PATH. Other open windows need a restart to see it.'
    }
    Write-Host 'Try: obscura fetch https://example.com --dump text'
}
