#Requires -Version 5.1
# Tybre.md Windows installer
#   irm https://raw.githubusercontent.com/Hyunki6040/tybre-md-releases/main/install.ps1 | iex

[Net.ServicePointManager]::SecurityProtocol = `
    [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

function Install-Tybre {
    $repo    = 'Hyunki6040/tybre-md-releases'
    $appName = 'Tybre.md'

    # ProgressPreference off -> Invoke-WebRequest downloads are ~10x faster on PS 5.1
    $oldProgress = $ProgressPreference
    $ProgressPreference = 'SilentlyContinue'

    try {
        Write-Host ''
        Write-Host 'Tybre.md Installer' -ForegroundColor White
        Write-Host '--------------------------------'

        # ── Windows check ───────────────────────────────────────────────────────
        if ($env:OS -ne 'Windows_NT') {
            Write-Host '[X] This installer is for Windows only.' -ForegroundColor Red
            return
        }
        Write-Host '==> Detected: Windows (x64)' -ForegroundColor Blue

        # ── Fetch latest release ────────────────────────────────────────────────
        Write-Host '==> Checking latest release...' -ForegroundColor Blue
        try {
            $release = Invoke-RestMethod `
                -Uri "https://api.github.com/repos/$repo/releases/latest" `
                -Headers @{ 'User-Agent' = 'tybre-installer' }
        } catch {
            Write-Host '[X] Failed to fetch release info. Check your internet connection.' -ForegroundColor Red
            return
        }

        $version = $release.tag_name
        if (-not $version) {
            Write-Host '[X] Could not determine version from GitHub API.' -ForegroundColor Red
            return
        }

        # Update the copy that is already there: a PC set up with the .msi keeps
        # the .msi, or the silent setup.exe would add a second Tybre next to it.
        # New PCs get the setup.exe (silent, per-user, no admin required).
        $uninstall = 'Software\Microsoft\Windows\CurrentVersion\Uninstall'
        $hasMsi = [bool](Get-ChildItem "HKLM:\$uninstall" -ErrorAction SilentlyContinue |
            Where-Object { $_.GetValue('DisplayName') -eq $appName -and $_.GetValue('UninstallString') -like '*msiexec*' })
        $patterns = @()
        if ($hasMsi) { $patterns += '*_x64_*.msi' }
        if (-not $hasMsi -or (Test-Path "HKCU:\$uninstall\$appName")) { $patterns += '*x64-setup.exe' }

        # Closing Tybre also ends the terminals inside it, this script included.
        if ($hasMsi -and $env:TERM_PROGRAM -eq $appName) {
            Write-Host '[X] Please run this in Windows PowerShell, outside Tybre: Tybre has to close to be updated.' -ForegroundColor Red
            return
        }

        function Find-WinAsset($rel) {
            return $rel.assets | Where-Object { $_.name -like $patterns[0] } | Select-Object -First 1
        }
        $asset = Find-WinAsset $release

        # macOS-only releases can lead the Windows builds; fall back to the most
        # recent release that actually ships a Windows installer.
        if (-not $asset) {
            Write-Host "==> $version has no Windows build yet; looking for the newest one..." -ForegroundColor Blue
            try {
                $releases = Invoke-RestMethod `
                    -Uri "https://api.github.com/repos/$repo/releases?per_page=30" `
                    -Headers @{ 'User-Agent' = 'tybre-installer' }
            } catch { $releases = @() }
            foreach ($rel in $releases) {
                $a = Find-WinAsset $rel
                if ($a) { $release = $rel; $version = $rel.tag_name; $asset = $a; break }
            }
        }
        if (-not $asset) {
            Write-Host '[X] Could not find a Windows installer (-setup.exe) in any recent release.' -ForegroundColor Red
            return
        }

        $openApp = Get-Process 'tybre-md' -ErrorAction SilentlyContinue | Select-Object -First 1 -ExpandProperty Path
        $wasRunning = [bool]$openApp
        if ($wasRunning) {
            Write-Host '[!] Tybre is open. It will close in 10 seconds and reopen after the update.' -ForegroundColor Yellow
            Write-Host '    Save your work now, or press Ctrl+C to stop.' -ForegroundColor Yellow
            Start-Sleep -Seconds 10
        }
        foreach ($pattern in $patterns) {
            $asset = $release.assets | Where-Object { $_.name -like $pattern } | Select-Object -First 1
            if (-not $asset) { continue }

            # ── Download ────────────────────────────────────────────────────────
            Write-Host "==> Downloading $appName $version..." -ForegroundColor Blue
            # Own random folder, then keep the file open: nothing can swap it between
            # the check and the installer, which may run with administrator rights.
            $dir = Join-Path $env:TEMP "tybre-$([guid]::NewGuid())"
            New-Item -ItemType Directory -Path $dir | Out-Null
            $tmp = Join-Path $dir $asset.name
            try {
                Invoke-WebRequest -Uri $asset.browser_download_url -OutFile $tmp -UseBasicParsing
            } catch {
                Remove-Item $dir -Recurse -Force -ErrorAction SilentlyContinue
                Write-Host '[X] Download failed.' -ForegroundColor Red
                return
            }

            # ── Install ─────────────────────────────────────────────────────────
            $lock = [IO.File]::Open($tmp, 'Open', 'Read', 'Read')
            $hash = 'sha256:' + (Get-FileHash -InputStream $lock -Algorithm SHA256).Hash
            if ($hash -ne $asset.digest) {
                $lock.Dispose()
                Remove-Item $dir -Recurse -Force -ErrorAction SilentlyContinue
                Write-Host '[X] The downloaded file does not match the release. Nothing was installed.' -ForegroundColor Red
                return
            }
            Write-Host '==> Installing...' -ForegroundColor Blue
            $last = $pattern -eq $patterns[-1]
            if ($tmp -like '*.msi') {
                Write-Host '    Windows will ask for permission. Choose Yes.'
                Get-Process 'tybre-md', 'tybre' -ErrorAction SilentlyContinue | Stop-Process -Force
                $file = "$env:SystemRoot\System32\msiexec.exe"
                $arguments = "/i `"$tmp`" /passive /norestart"
                if ($wasRunning -and $last) { $arguments += ' AUTOLAUNCHAPP=True' }
            } else {
                # NSIS: /S = silent (closes a running Tybre itself), /R = reopen it
                $file = $tmp
                $arguments = '/S'
                if ($wasRunning -and $last) { $arguments += ' /R' }
            }
            try {
                # Not -Wait: that also waits for the Tybre the installer reopens
                $proc = Start-Process -FilePath $file -ArgumentList $arguments -PassThru
                $null = $proc.Handle # without this PowerShell 5.1 loses the exit code
                $proc.WaitForExit()
                $code = $proc.ExitCode
            } catch { $code = $_.Exception.Message } finally { $lock.Dispose() }
            Remove-Item $dir -Recurse -Force -ErrorAction SilentlyContinue

            # 3010 = installed, Windows wants a restart to finish
            if ($code -ne 0 -and $code -ne 3010) {
                Write-Host "[X] Installation failed ($code). Close Tybre and try again." -ForegroundColor Red
                if ($wasRunning -and -not (Get-Process 'tybre-md' -ErrorAction SilentlyContinue)) { Start-Process $openApp }
                return
            }
            if ($code -eq 3010) { Write-Host '[!] Restart Windows to finish the update.' -ForegroundColor Yellow }
        }

        # ── Done ────────────────────────────────────────────────────────────────
        Write-Host ''
        Write-Host "[OK] $appName $version installed successfully!" -ForegroundColor Green
        Write-Host ''
        Write-Host '  Launch from the Start Menu -> search "Tybre"'
        Write-Host ''
    }
    finally {
        $ProgressPreference = $oldProgress
    }
}

Install-Tybre
