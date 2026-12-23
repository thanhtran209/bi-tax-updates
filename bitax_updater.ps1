param([switch]$Force)
$ErrorActionPreference = "Stop"
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$BaseUrl = "https://raw.githubusercontent.com/thanhtran209/bi-tax-updates/main"
$RootDir = Join-Path $env:LOCALAPPDATA "BiTax"
$ExtDir = Join-Path $RootDir "ext"
$TmpDir = Join-Path $RootDir "tmp"
$LogFile = Join-Path $RootDir "update.log"

New-Item -ItemType Directory -Force -Path $RootDir | Out-Null

function Write-Log([string]$msg) {
  $ts = (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
  Add-Content -Path $LogFile -Value "[$ts] $msg" -Encoding UTF8
}

try {
  $nocache = [DateTimeOffset]::UtcNow.ToUnixTimeSeconds()
  $verUrl = "$BaseUrl/version.json?t=$nocache"
  $remote = Invoke-RestMethod -Uri $verUrl -UseBasicParsing -TimeoutSec 20
  if (-not $remote.version -or -not $remote.zipUrl -or -not $remote.sha256Zip) {
    throw "version.json thieu truong bat buoc"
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
  Invoke-WebRequest -Uri "$($remote.zipUrl)?t=$nocache" -OutFile $zipPath -UseBasicParsing -TimeoutSec 60

  $actualHash = (Get-FileHash -Path $zipPath -Algorithm SHA256).Hash.ToLowerInvariant()
  $expectedHash = ([string]$remote.sha256Zip).ToLowerInvariant()
  if ($actualHash -ne $expectedHash) {
    throw "Sai ma kiem tra SHA-256 (nhan $actualHash, mong doi $expectedHash)"
  }

  Expand-Archive -Path $zipPath -DestinationPath $stagingDir -Force
  if (-not (Test-Path (Join-Path $stagingDir "manifest.json"))) {
    throw "Goi tai ve khong hop le (khong co manifest.json)"
  }

  New-Item -ItemType Directory -Force -Path $ExtDir | Out-Null
  & robocopy $stagingDir $ExtDir /MIR /R:3 /W:1 /NFL /NDL /NJH /NJS /NP | Out-Null
  if ($LASTEXITCODE -ge 8) {
    throw "Robocopy loi ma $LASTEXITCODE"
  }

  Remove-Item -Recurse -Force $TmpDir -ErrorAction SilentlyContinue
  Write-Log "Da cap nhat thanh cong: $localVer -> $($remote.version)"
  Write-Output "UPDATED:$($remote.version)"
} catch {
  Write-Log "LOI: $($_.Exception.Message)"
  Write-Error $_.Exception.Message
  exit 1
}
