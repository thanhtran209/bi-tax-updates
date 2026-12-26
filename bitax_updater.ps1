param([switch]$Force)
$ErrorActionPreference = "Stop"
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$BaseUrl = "https://raw.githubusercontent.com/thanhtran209/bi-tax-updates/main"
$AllowedZipPrefix = "$BaseUrl/"
$RootDir = Join-Path $env:LOCALAPPDATA "BiTax"
$ExtDir = Join-Path $RootDir "ext"
$BakDir = Join-Path $RootDir "ext.bak"
$TmpDir = Join-Path $RootDir "tmp"
$LogFile = Join-Path $RootDir "update.log"
$MaxLogBytes = 262144

New-Item -ItemType Directory -Force -Path $RootDir | Out-Null

function Write-Log([string]$msg) {
  try {
    if ((Test-Path $LogFile) -and ((Get-Item $LogFile).Length -gt $MaxLogBytes)) {
      $tail = Get-Content -Path $LogFile -Tail 200 -Encoding UTF8
      Set-Content -Path $LogFile -Value $tail -Encoding UTF8
    }
  } catch {}
  $ts = (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
  Add-Content -Path $LogFile -Value "[$ts] $msg" -Encoding UTF8
}

$createdNew = $false
$mutex = New-Object System.Threading.Mutex($false, "Global\BiTaxUpdater", [ref]$createdNew)
$hasHandle = $false
try {
  try {
    $hasHandle = $mutex.WaitOne(0, $false)
  } catch [System.Threading.AbandonedMutexException] {
    $hasHandle = $true
  }
  if (-not $hasHandle) {
    Write-Output "BUSY"
    exit 0
  }

  $nocache = [DateTimeOffset]::UtcNow.ToUnixTimeSeconds()
  $verUrl = "$BaseUrl/version.json?t=$nocache"
  $remote = Invoke-RestMethod -Uri $verUrl -UseBasicParsing -TimeoutSec 20
  if (-not $remote.version -or -not $remote.zipUrl -or -not $remote.sha256Zip) {
    throw "version.json thieu truong bat buoc"
  }
  if (-not ([string]$remote.zipUrl).StartsWith($AllowedZipPrefix, [System.StringComparison]::OrdinalIgnoreCase)) {
    throw "zipUrl khong nam trong danh sach cho phep"
  }

  $localVer = ""
  $manifestPath = Join-Path $ExtDir "manifest.json"
  if (Test-Path $manifestPath) {
    try { $localVer = (Get-Content $manifestPath -Raw -Encoding UTF8 | ConvertFrom-Json).version } catch {}
  }

  if (-not $Force -and $localVer -eq $remote.version) {
    Write-Output "UP_TO_DATE:$localVer"
    exit 0
  }

  if (Test-Path $TmpDir) { Remove-Item -Recurse -Force $TmpDir }
  New-Item -ItemType Directory -Force -Path $TmpDir | Out-Null
  $zipPath = Join-Path $TmpDir "bi-tax-latest.zip"
  $stagingDir = Join-Path $TmpDir "staging"

  Write-Output "Dang tai Bi Tax v$($remote.version)..."
  $zipSep = if ($remote.zipUrl.Contains("?")) { "&" } else { "?" }
  Invoke-WebRequest -Uri "$($remote.zipUrl)${zipSep}t=$nocache" -OutFile $zipPath -UseBasicParsing -TimeoutSec 60

  $actualHash = (Get-FileHash -Path $zipPath -Algorithm SHA256).Hash.ToLowerInvariant()
  $expectedHash = ([string]$remote.sha256Zip).ToLowerInvariant()
  if ($actualHash -ne $expectedHash) {
    throw "Sai ma kiem tra SHA-256 (nhan $actualHash, mong doi $expectedHash)"
  }

  Expand-Archive -Path $zipPath -DestinationPath $stagingDir -Force
  if (-not (Test-Path (Join-Path $stagingDir "manifest.json"))) {
    throw "Goi tai ve khong hop le (khong co manifest.json)"
  }

  # Backup existing ext folder before mirroring so we can rollback on robocopy failure
  $hadBackup = $false
  if (Test-Path $ExtDir) {
    if (Test-Path $BakDir) { Remove-Item -Recurse -Force $BakDir -ErrorAction SilentlyContinue }
    New-Item -ItemType Directory -Force -Path $BakDir | Out-Null
    & robocopy $ExtDir $BakDir /MIR /R:2 /W:1 /NFL /NDL /NJH /NJS /NP | Out-Null
    if ($LASTEXITCODE -lt 8) {
      $hadBackup = $true
    }
  }

  New-Item -ItemType Directory -Force -Path $ExtDir | Out-Null
  & robocopy $stagingDir $ExtDir /MIR /R:3 /W:1 /NFL /NDL /NJH /NJS /NP | Out-Null
  if ($LASTEXITCODE -ge 8) {
    $errCode = $LASTEXITCODE
    if ($hadBackup -and (Test-Path $BakDir)) {
      & robocopy $BakDir $ExtDir /MIR /R:2 /W:1 /NFL /NDL /NJH /NJS /NP | Out-Null
      Write-Log "Khoi phuc ext tu ext.bak sau loi robocopy ma $errCode"
    }
    throw "Robocopy loi ma $errCode"
  }

  if (Test-Path $BakDir) { Remove-Item -Recurse -Force $BakDir -ErrorAction SilentlyContinue }
  Remove-Item -Recurse -Force $TmpDir -ErrorAction SilentlyContinue
  Write-Log "Da cap nhat thanh cong: $localVer -> $($remote.version)"
  Write-Output "UPDATED:$($remote.version)"
} catch {
  Write-Log "LOI: $($_.Exception.Message)"
  Write-Error $_.Exception.Message
  exit 1
} finally {
  if ($hasHandle) {
    try { $mutex.ReleaseMutex() } catch {}
  }
  $mutex.Dispose()
}
