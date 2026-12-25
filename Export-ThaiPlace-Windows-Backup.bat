@echo off
setlocal
title Thai Place POS - Windows Data Export (for macOS Import)
echo.
echo ============================================================
echo   Thai Place POS - Export Windows Staff, Menu ^& Settings
echo ============================================================
echo.
set "BAT_FILE=%~f0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "$c = Get-Content -Raw -LiteralPath $env:BAT_FILE; $ps = ($c -split '(?m)^::PS_START::\r?\n', 2)[1]; Invoke-Expression $ps"
echo.
pause
exit /b

::PS_START::
$ErrorActionPreference = 'Stop'

# Collect candidate Documents folders (handles normal Documents and OneDrive-redirected Documents)
$docDirs = New-Object System.Collections.Generic.List[string]
foreach ($d in @(
  [Environment]::GetFolderPath('MyDocuments'),
  (Join-Path $env:USERPROFILE 'Documents'),
  (Join-Path $env:USERPROFILE 'OneDrive\Documents')
)) {
  if ($d -and (Test-Path $d) -and -not $docDirs.Contains($d)) {
    $docDirs.Add($d)
  }
}

# 1) Find newest latest.json (or newest backup-*.json) across D:\Backups\ThaiPlace and Documents\ThaiPlaceBackups
$backupDirs = New-Object System.Collections.Generic.List[string]
if (Test-Path 'D:\Backups\ThaiPlace') { $backupDirs.Add('D:\Backups\ThaiPlace') }
foreach ($d in $docDirs) {
  $b = Join-Path $d 'ThaiPlaceBackups'
  if ((Test-Path $b) -and -not $backupDirs.Contains($b)) { $backupDirs.Add($b) }
}

$backupCandidates = @()
foreach ($bDir in $backupDirs) {
  $latest = Join-Path $bDir 'latest.json'
  if (Test-Path $latest) { $backupCandidates += Get-Item -LiteralPath $latest }
  $dated = Get-ChildItem -LiteralPath $bDir -Filter 'backup-*.json' -File -ErrorAction SilentlyContinue
  if ($dated) { $backupCandidates += $dated }
}
$bestBackup = $backupCandidates | Sort-Object LastWriteTime -Descending | Select-Object -First 1

# 2) Find newest ThaiPlaceSettings.json
$settingsCandidates = @()
foreach ($d in $docDirs) {
  $sFile = Join-Path $d 'ThaiPlaceSettings.json'
  if (Test-Path $sFile) { $settingsCandidates += Get-Item -LiteralPath $sFile }
}
$bestSettings = $settingsCandidates | Sort-Object LastWriteTime -Descending | Select-Object -First 1

if (-not $bestBackup -and -not $bestSettings) {
  Write-Host '[ERROR] Could not find any Thai Place POS backup or settings files on this PC.' -ForegroundColor Red
  Write-Host 'Checked:' -ForegroundColor Yellow
  Write-Host '  - D:\Backups\ThaiPlace\'
  foreach ($d in $docDirs) { Write-Host "  - $d\ThaiPlaceBackups\ and ThaiPlaceSettings.json" }
  Write-Host ''
  Write-Host 'Tip: Open Thai Place POS on this Windows PC, wait 15 seconds so it writes latest.json, then run this script again.' -ForegroundColor Cyan
  return
}

$merged = [ordered]@{}

# Load ThaiPlaceSettings.json first (base settings)
if ($bestSettings) {
  Write-Host "Found settings file: $($bestSettings.FullName) (updated $($bestSettings.LastWriteTime))" -ForegroundColor Gray
  try {
    $sObj = Get-Content -Raw -Encoding UTF8 -LiteralPath $bestSettings.FullName | ConvertFrom-Json
    foreach ($p in $sObj.PSObject.Properties) {
      if ($p.Value -is [string]) { $merged[$p.Name] = $p.Value }
    }
  } catch {
    Write-Host "  Warning: Could not parse $($bestSettings.FullName): $_" -ForegroundColor Yellow
  }
}

# Overlay latest.json (contains staff, custom menu, prices, PINs, gift cards, regulars, check #, orders)
if ($bestBackup) {
  Write-Host "Found backup file:   $($bestBackup.FullName) (updated $($bestBackup.LastWriteTime))" -ForegroundColor Gray
  try {
    $bObj = Get-Content -Raw -Encoding UTF8 -LiteralPath $bestBackup.FullName | ConvertFrom-Json
    foreach ($p in $bObj.PSObject.Properties) {
      if ($p.Value -is [string]) {
        # Never overwrite a non-empty array with an empty array
        if ($merged.Contains($p.Name) -and ($p.Value -eq '[]' -or $p.Value -eq '')) { continue }
        $merged[$p.Name] = $p.Value
      }
    }
  } catch {
    Write-Host "  Warning: Could not parse $($bestBackup.FullName): $_" -ForegroundColor Yellow
  }
}

# If ThaiPlaceSettings.json is strictly newer than latest.json, let its non-empty settings take priority
if ($bestSettings -and $bestBackup -and ($bestSettings.LastWriteTime -gt $bestBackup.LastWriteTime)) {
  try {
    $sObj = Get-Content -Raw -Encoding UTF8 -LiteralPath $bestSettings.FullName | ConvertFrom-Json
    foreach ($p in $sObj.PSObject.Properties) {
      if ($p.Value -is [string] -and $p.Value -ne '[]' -and $p.Value -ne '') {
        $merged[$p.Name] = $p.Value
      }
    }
  } catch {}
}

if ($merged.Count -eq 0) {
  Write-Host '[ERROR] Backup files were found but contained no usable settings.' -ForegroundColor Red
  return
}

# Write UTF-8 WITHOUT BOM to Desktop so macOS Thai Place POS Import Backup reads it cleanly
$desktop = [Environment]::GetFolderPath('Desktop')
if (-not $desktop -or -not (Test-Path $desktop)) { $desktop = Join-Path $env:USERPROFILE 'Desktop' }
$stamp = Get-Date -Format 'yyyy-MM-dd'
$outPath = Join-Path $desktop "ThaiPlace-Windows-Migration-$stamp.json"

$jsonText = $merged | ConvertTo-Json -Depth 10
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText($outPath, $jsonText, $utf8NoBom)

# 3) Also archive ALL historical backup & config files into a companion ZIP on Desktop for record-keeping
$zipPath = Join-Path $desktop "ThaiPlace-Windows-OldBackups-$stamp.zip"
$stageDir = Join-Path ([System.IO.Path]::GetTempPath()) ("ThaiPlaceStage_" + [Guid]::NewGuid().ToString('N'))
$archivedFileCount = 0
try {
  New-Item -ItemType Directory -Path $stageDir -Force | Out-Null
  $idx = 0
  foreach ($bDir in $backupDirs) {
    $files = Get-ChildItem -LiteralPath $bDir -File -ErrorAction SilentlyContinue
    if ($files -and $files.Count -gt 0) {
      $idx++
      $subName = if ($bDir -like 'D:*') { 'D_Backups_ThaiPlace' } else { "Documents_ThaiPlaceBackups_$idx" }
      $destSub = Join-Path $stageDir $subName
      New-Item -ItemType Directory -Path $destSub -Force | Out-Null
      foreach ($f in $files) {
        Copy-Item -LiteralPath $f.FullName -Destination (Join-Path $destSub $f.Name) -Force
        $archivedFileCount++
      }
    }
  }
  $cfgSub = Join-Path $stageDir 'SettingsFiles'
  foreach ($d in $docDirs) {
    foreach ($cfgName in @('ThaiPlaceSettings.json', 'ThaiPlaceSettings.json.prev', 'ThaiPlacePrintSettings.json', 'ThaiPlaceSquareSettings.json')) {
      $src = Join-Path $d $cfgName
      if (Test-Path $src) {
        if (-not (Test-Path $cfgSub)) { New-Item -ItemType Directory -Path $cfgSub -Force | Out-Null }
        $destFile = Join-Path $cfgSub $cfgName
        if (-not (Test-Path $destFile)) {
          Copy-Item -LiteralPath $src -Destination $destFile -Force
          $archivedFileCount++
        }
      }
    }
  }
  if ($archivedFileCount -gt 0) {
    if (Test-Path $zipPath) { Remove-Item -LiteralPath $zipPath -Force }
    Compress-Archive -Path (Join-Path $stageDir '*') -DestinationPath $zipPath -CompressionLevel Optimal
  }
} catch {
  Write-Host "  Warning: Could not create historical backups ZIP: $_" -ForegroundColor Yellow
  $archivedFileCount = 0
} finally {
  if (Test-Path $stageDir) { Remove-Item -LiteralPath $stageDir -Recurse -Force -ErrorAction SilentlyContinue }
}

# Helper to count JSON array items safely
function Count-JsonArray($key) {
  if (-not $merged.Contains($key)) { return 0 }
  try {
    $arr = $merged[$key] | ConvertFrom-Json
    if ($arr -is [System.Array]) { return $arr.Count }
    if ($null -ne $arr) { return 1 }
  } catch {}
  return 0
}

$staffCount   = Count-JsonArray 'thaiplace_staff'
$menuCount    = Count-JsonArray 'thaiplace_custom_menu'
$giftCount    = [Math]::Max((Count-JsonArray 'thaiplace_gift_cards'), (Count-JsonArray 'thaiplace_gift_cards_safe'))
$regularCount = Count-JsonArray 'thaiplace_regulars'
$orderCount   = Count-JsonArray 'thaiplace_orders'

Write-Host ''
Write-Host 'SUCCESS! Created on your Windows Desktop:' -ForegroundColor Green
Write-Host "  1) Import into Mac POS:  $outPath" -ForegroundColor White
if ($archivedFileCount -gt 0) {
  Write-Host "  2) Historical Archive:   $zipPath ($archivedFileCount files)" -ForegroundColor White
}
Write-Host ''
Write-Host 'Included in the Mac import file:' -ForegroundColor Cyan
Write-Host "  - Staff & PINs:         $staffCount staff member(s)"
Write-Host "  - Custom Menu & Prices: $(if ($menuCount -gt 0) { "$menuCount items" } else { 'Default menu' })"
Write-Host "  - Protein/Extra Prices: $(if ($merged.Contains('thaiplace_protein_prices') -or $merged.Contains('thaiplace_extra_prices')) { 'Yes' } else { 'Default' })"
Write-Host "  - Manager PIN:          $(if ($merged.Contains('thaiplace_manager_pin')) { 'Yes' } else { 'Default (9943)' })"
Write-Host "  - Gift Cards:           $giftCount"
Write-Host "  - Regular Customers:    $regularCount"
Write-Host "  - Today's Orders:       $orderCount (optional on import)"
Write-Host ''
Write-Host 'NEXT STEPS ON YOUR MAC:' -ForegroundColor Yellow
Write-Host '  1. Copy ThaiPlace-Windows-Migration-*.json (and optional OldBackups .zip) to your Mac.'
Write-Host '  2. Open Thai Place POS on your Mac -> Manager -> Settings.'
Write-Host '  3. Under "Transfer Staff & Settings", click "Import Backup" and select the .json file.'
Write-Host '  4. Review the preview (all plain-text Windows PINs are auto-hashed on import) and click "Confirm & Reload".'
Write-Host '  5. Keep the .zip file in ~/Documents/ThaiPlaceBackups-WindowsArchive/ for long-term records.'
