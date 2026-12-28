$ErrorActionPreference = 'Stop'
$here = $PSScriptRoot
$html = Join-Path $here 'index.html'
$ico  = Join-Path $here 'icon.ico'
$desktop = [Environment]::GetFolderPath('Desktop')
$lnk = Join-Path $desktop 'Китайский язык.lnk'
$edge = @("${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe", "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe") | Where-Object { Test-Path $_ } | Select-Object -First 1
$chrome = @("$env:ProgramFiles\Google\Chrome\Application\chrome.exe", "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe", "$env:LOCALAPPDATA\Google\Chrome\Application\chrome.exe") | Where-Object { Test-Path $_ } | Select-Object -First 1
if ($edge) { $browser = $edge } elseif ($chrome) { $browser = $chrome } else { $browser = $null }
$uri = ([System.Uri]$html).AbsoluteUri
$sh = (New-Object -ComObject WScript.Shell).CreateShortcut($lnk)
if ($browser) { $sh.TargetPath = $browser; $sh.Arguments = '--app="' + $uri + '"' } else { $sh.TargetPath = $html }
$sh.IconLocation = $ico
$sh.WorkingDirectory = $here
$sh.Description = 'Китайский язык'
$sh.Save()
Write-Host ''
Write-Host 'Готово! Ярлык "Китайский язык" создан на рабочем столе.'
if (-not $browser) { Write-Host 'Edge и Chrome не найдены: приложение откроется в браузере по умолчанию.' }
