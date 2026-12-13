param([string]$gameroot = "")

$ErrorActionPreference = "Stop"
if ([string]::IsNullOrWhiteSpace($gameroot) -or !(Test-Path -LiteralPath $gameroot -PathType Container)) {
    Add-Type -AssemblyName System.Windows.Forms
    $dialog = New-Object System.Windows.Forms.FolderBrowserDialog
    $dialog.Description = "Выберите корневую папку Steam игры ZanZarah"
    if ($dialog.ShowDialog() -ne [System.Windows.Forms.DialogResult]::OK) { exit 1 }
    $gameroot = $dialog.SelectedPath
}
$gameroot = $gameroot.TrimEnd('\','/')
$scriptdir = Split-Path -Parent $MyInvocation.MyCommand.Path
$exe = Join-Path $gameroot "System\zanthp.exe"
if (!(Test-Path -LiteralPath $exe -PathType Leaf)) { throw "zanthp.exe not found: $exe" }
Write-Host "[zms] Консоль работает. Сейчас автоматически устанавливается Display Fixer."
Write-Host "[zms] The console is working. Display Fixer is being installed automatically."
Write-Host "[zms] Это может занять около 1-2 минут, пожалуйста, не закрывайте окно."
Write-Host "[zms] This may take about 1-2 minutes. Please do not close this window."

& powershell.exe -NoProfile -ExecutionPolicy Bypass -STA -File (Join-Path $scriptdir "Zanzarah_Display_Fixer.ps1") -AutoPath $exe
if ($LASTEXITCODE -ne 0) { throw "Display Fixer failed" }
& powershell.exe -NoProfile -ExecutionPolicy Bypass -File (Join-Path $scriptdir "install_zms.ps1") -gameroot $gameroot
if ($LASTEXITCODE -ne 0) { throw "language/Alt+Tab/DDrawCompat installation failed" }
Write-Host "[zms] complete unified installation finished"
