param(
  [ValidateSet("inspect", "validate", "cloud-check", "secret-scan", "clean", "package", "verify-zip", "all")]
  [string]$Action = "inspect",
  [string]$PackageRoot = "",
  [string]$ZipPath = "",
  [string]$VerifyDir = "",
  [int]$Port = 8027,
  [int]$CloudPort = 8123,
  [switch]$KeepExtract
)

$ErrorActionPreference = "Stop"

function Find-DefaultPackageRoot {
  if ($env:KOM_WORKBENCH_ROOT -and (Test-Path -LiteralPath $env:KOM_WORKBENCH_ROOT)) {
    return (Resolve-Path -LiteralPath $env:KOM_WORKBENCH_ROOT).Path
  }
  $roots = Get-ChildItem -Path "C:\OAI*" -Directory -ErrorAction SilentlyContinue
  foreach ($candidateRoot in $roots) {
    $hits = Get-ChildItem -LiteralPath $candidateRoot.FullName -Recurse -Directory -Filter "KOM_WB_V24" -ErrorAction SilentlyContinue |
      Where-Object { Test-Path -LiteralPath (Join-Path $_.FullName "package_integrity.py") }
    if ($hits) {
      return (Resolve-Path -LiteralPath $hits[0].FullName).Path
    }
  }
  throw "Could not auto-detect KOM_WB_V24. Pass -PackageRoot or set KOM_WORKBENCH_ROOT."
}

function Resolve-Root {
  param([string]$Root)
  if (-not $Root) {
    $Root = Find-DefaultPackageRoot
  }
  if (-not (Test-Path -LiteralPath $Root)) {
    throw "Package root not found: $Root"
  }
  return (Resolve-Path -LiteralPath $Root).Path
}

function Get-DefaultZip {
  param([string]$Root)
  if ($ZipPath) { return $ZipPath }
  return (Join-Path (Split-Path $Root -Parent) ((Split-Path $Root -Leaf) + ".zip"))
}

function Get-DefaultVerifyDir {
  param([string]$Root)
  if ($VerifyDir) { return $VerifyDir }
  return (Join-Path (Split-Path $Root -Parent) ("_verify_extract_" + (Split-Path $Root -Leaf)))
}

function Assert-InsideParent {
  param([string]$Target, [string]$Parent)
  $parentPath = (Resolve-Path -LiteralPath $Parent).Path
  if (Test-Path -LiteralPath $Target) {
    $targetPath = (Resolve-Path -LiteralPath $Target).Path
    if (-not $targetPath.StartsWith($parentPath)) {
      throw "Unsafe target outside parent: $targetPath"
    }
  }
}

function Get-PythonPath {
  param([string]$Root)
  $py = Join-Path $Root "runtime\python\python.exe"
  if (-not (Test-Path -LiteralPath $py)) {
    throw "Embedded Python missing: $py"
  }
  return $py
}

function Stop-Port {
  param([int]$TargetPort)
  $lines = netstat -ano | Select-String -Pattern (":$TargetPort\s+.*LISTENING")
  foreach ($line in $lines) {
    $parts = ($line.ToString() -split "\s+") | Where-Object { $_ }
    $processId = [int]$parts[-1]
    if ($processId -gt 0) {
      Stop-Process -Id $processId -Force -ErrorAction SilentlyContinue
    }
  }
}

function Clean-Release {
  param([string]$Root)
  Get-ChildItem -LiteralPath $Root -Recurse -Directory -Force -Filter "__pycache__" |
    ForEach-Object { Remove-Item -LiteralPath $_.FullName -Recurse -Force }
  $privateFiles = @(
    "app\config\llm_config.local.json",
    "app\data\current_profile_config.json",
    "app\data\final_rx_prescription.json",
    "app\data\latest_pathway_run.json"
  )
  foreach ($rel in $privateFiles) {
    $path = Join-Path $Root $rel
    if (Test-Path -LiteralPath $path) {
      Remove-Item -LiteralPath $path -Force
    }
  }
}

function Inspect-Package {
  param([string]$Root)
  $required = @(
    "app\static\kom_v9.js",
    "app\backend\server.py",
    "app\data\v9_workbench_content.json",
    "app\data\kom_workbench.sqlite",
    "runtime\python\python.exe",
    "package_integrity.py",
    "PACKAGE_MANIFEST.json",
    "Start_KOM_Workbench_Portable.bat",
    "Dockerfile",
    ".dockerignore",
    "render.yaml",
    "README_GITHUB_AND_WEB_DEPLOY.md",
    ".github\workflows\windows-package-validation.yml"
  )
  $missing = @()
  foreach ($rel in $required) {
    if (-not (Test-Path -LiteralPath (Join-Path $Root $rel))) {
      $missing += $rel
    }
  }
  $manifest = Get-Content -LiteralPath (Join-Path $Root "PACKAGE_MANIFEST.json") -Raw | ConvertFrom-Json
  [pscustomobject]@{
    action = "inspect"
    root = $Root
    version = $manifest.version
    release_status = $manifest.release_status
    missing_required = $missing
    pycache_count = (Get-ChildItem -LiteralPath $Root -Recurse -Directory -Force -Filter "__pycache__" | Measure-Object).Count
    has_private_llm_config = (Test-Path -LiteralPath (Join-Path $Root "app\config\llm_config.local.json"))
  }
}

function Run-Integrity {
  param([string]$Root, [int]$TargetPort)
  $py = Get-PythonPath $Root
  $oldPort = $env:KOM_PORT
  $env:KOM_PORT = [string]$TargetPort
  try {
    & $py (Join-Path $Root "package_integrity.py")
    if ($LASTEXITCODE -ne 0) {
      throw "package_integrity.py failed with exit code $LASTEXITCODE"
    }
  } finally {
    if ($null -eq $oldPort) {
      Remove-Item Env:KOM_PORT -ErrorAction SilentlyContinue
    } else {
      $env:KOM_PORT = $oldPort
    }
  }
}

function Test-CloudMode {
  param([string]$Root, [int]$TargetPort)
  Stop-Port -TargetPort $TargetPort
  $py = Get-PythonPath $Root
  $oldPort = $env:PORT
  $oldHost = $env:KOM_HOST
  $oldKPort = $env:KOM_PORT
  $oldDemo = $env:KOM_PUBLIC_DEMO
  $env:PORT = [string]$TargetPort
  Remove-Item Env:KOM_HOST -ErrorAction SilentlyContinue
  Remove-Item Env:KOM_PORT -ErrorAction SilentlyContinue
  $env:KOM_PUBLIC_DEMO = "1"
  $proc = Start-Process -FilePath $py -ArgumentList @((Join-Path $Root "app\backend\server.py")) -WorkingDirectory $Root -PassThru -WindowStyle Hidden
  try {
    $ready = $false
    for ($i = 0; $i -lt 30; $i++) {
      try {
        $resp = Invoke-WebRequest -Uri "http://127.0.0.1:$TargetPort/api/v9/validate" -UseBasicParsing -TimeoutSec 2
        if ($resp.StatusCode -eq 200) { $ready = $true; break }
      } catch {}
      Start-Sleep -Milliseconds 500
    }
    if (-not $ready) { throw "Cloud-mode server did not become ready on port $TargetPort" }
    $status = (Invoke-RestMethod -Uri "http://127.0.0.1:$TargetPort/api/settings/llm/status" -TimeoutSec 5).data
    $save = Invoke-RestMethod -Method Post -Uri "http://127.0.0.1:$TargetPort/api/settings/llm/save" -ContentType "application/json" -Body '{"api_key":"public-demo-non-secret-placeholder","base_url":"https://example.invalid/v1"}' -TimeoutSec 5
    $keyFile = Test-Path -LiteralPath (Join-Path $Root "app\config\llm_config.local.json")
    if ($save.data.status -ne "public_demo_not_persisted" -or $keyFile) {
      throw "Public demo key persistence gate failed."
    }
    [pscustomobject]@{
      action = "cloud-check"
      port = $TargetPort
      public_demo_mode = $status.public_demo_mode
      save_status = $save.data.status
      key_file_exists = $keyFile
    }
  } finally {
    Stop-Process -Id $proc.Id -Force -ErrorAction SilentlyContinue
    if ($null -eq $oldPort) { Remove-Item Env:PORT -ErrorAction SilentlyContinue } else { $env:PORT = $oldPort }
    if ($null -eq $oldHost) { Remove-Item Env:KOM_HOST -ErrorAction SilentlyContinue } else { $env:KOM_HOST = $oldHost }
    if ($null -eq $oldKPort) { Remove-Item Env:KOM_PORT -ErrorAction SilentlyContinue } else { $env:KOM_PORT = $oldKPort }
    if ($null -eq $oldDemo) { Remove-Item Env:KOM_PUBLIC_DEMO -ErrorAction SilentlyContinue } else { $env:KOM_PUBLIC_DEMO = $oldDemo }
  }
}

function Test-SecretScan {
  param([string]$Root)
  $patterns = "sk-[A-Za-z0-9]{16,}"
  $hits = Get-ChildItem -LiteralPath $Root -Recurse -File -Force |
    Where-Object { -not $_.FullName.Contains("\runtime\") -and $_.Length -lt 200MB } |
    Select-String -Pattern $patterns -AllMatches -ErrorAction SilentlyContinue
  $count = ($hits | Measure-Object).Count
  if ($count -ne 0) {
    throw "Secret scan found $count possible key hits."
  }
  [pscustomobject]@{
    action = "secret-scan"
    secret_hit_count = 0
  }
}

function Build-Zip {
  param([string]$Root, [string]$Zip)
  if (Test-Path -LiteralPath $Zip) {
    Remove-Item -LiteralPath $Zip -Force
  }
  Compress-Archive -LiteralPath $Root -DestinationPath $Zip -CompressionLevel Optimal -Force
  Add-Type -AssemblyName System.IO.Compression.FileSystem
  $archive = [System.IO.Compression.ZipFile]::OpenRead($Zip)
  try {
    $names = $archive.Entries.FullName
    foreach ($needle in @("Start_KOM_Workbench_Portable.bat", "Dockerfile", ".dockerignore", "render.yaml", "README_GITHUB_AND_WEB_DEPLOY.md", "windows-package-validation.yml")) {
      if (-not ($names | Where-Object { $_ -like "*$needle" })) {
        throw "Zip missing expected file: $needle"
      }
    }
  } finally {
    $archive.Dispose()
  }
  $item = Get-Item -LiteralPath $Zip
  $hash = Get-FileHash -LiteralPath $Zip -Algorithm SHA256
  [pscustomobject]@{
    action = "package"
    zip = $Zip
    size_mb = [math]::Round($item.Length / 1MB, 2)
    sha256 = $hash.Hash
  }
}

function Verify-Zip {
  param([string]$Root, [string]$Zip, [string]$VerifyPath, [int]$TargetPort, [int]$CloudModePort, [switch]$Keep)
  if (-not (Test-Path -LiteralPath $Zip)) {
    throw "Zip not found: $Zip"
  }
  $parent = Split-Path $Root -Parent
  Assert-InsideParent -Target $VerifyPath -Parent $parent
  if (Test-Path -LiteralPath $VerifyPath) {
    Remove-Item -LiteralPath $VerifyPath -Recurse -Force
  }
  New-Item -ItemType Directory -Path $VerifyPath | Out-Null
  Expand-Archive -LiteralPath $Zip -DestinationPath $VerifyPath -Force
  $extractedRoot = Join-Path $VerifyPath (Split-Path $Root -Leaf)
  if (-not (Test-Path -LiteralPath $extractedRoot)) {
    $children = Get-ChildItem -LiteralPath $VerifyPath -Directory
    if ($children.Count -eq 1) { $extractedRoot = $children[0].FullName }
  }
  Stop-Port -TargetPort $TargetPort
  Run-Integrity -Root $extractedRoot -TargetPort $TargetPort
  Test-CloudMode -Root $extractedRoot -TargetPort $CloudModePort | Out-Null
  Test-SecretScan -Root $extractedRoot | Out-Null
  if (-not $Keep) {
    Remove-Item -LiteralPath $VerifyPath -Recurse -Force
  }
  [pscustomobject]@{
    action = "verify-zip"
    extracted_root = $extractedRoot
    removed_verify_dir = (-not (Test-Path -LiteralPath $VerifyPath))
  }
}

$root = Resolve-Root $PackageRoot
$zip = Get-DefaultZip $root
$verify = Get-DefaultVerifyDir $root

switch ($Action) {
  "inspect" { Inspect-Package -Root $root | ConvertTo-Json -Depth 6 }
  "clean" { Clean-Release -Root $root; Inspect-Package -Root $root | ConvertTo-Json -Depth 6 }
  "validate" { Stop-Port -TargetPort $Port; Run-Integrity -Root $root -TargetPort $Port; Clean-Release -Root $root; @{ action = "validate"; status = "PASS"; port = $Port } | ConvertTo-Json -Depth 6 }
  "cloud-check" { Test-CloudMode -Root $root -TargetPort $CloudPort | ConvertTo-Json -Depth 6 }
  "secret-scan" { Test-SecretScan -Root $root | ConvertTo-Json -Depth 6 }
  "package" { Clean-Release -Root $root; Build-Zip -Root $root -Zip $zip | ConvertTo-Json -Depth 6 }
  "verify-zip" { Verify-Zip -Root $root -Zip $zip -VerifyPath $verify -TargetPort $Port -CloudModePort $CloudPort -Keep:$KeepExtract | ConvertTo-Json -Depth 6 }
  "all" {
    $out = [ordered]@{}
    $out.inspect_before = Inspect-Package -Root $root
    Stop-Port -TargetPort $Port
    Run-Integrity -Root $root -TargetPort $Port
    $out.validate = @{ status = "PASS"; port = $Port }
    $out.cloud_check = Test-CloudMode -Root $root -TargetPort $CloudPort
    $out.secret_scan = Test-SecretScan -Root $root
    Clean-Release -Root $root
    $out.package = Build-Zip -Root $root -Zip $zip
    $out.verify_zip = Verify-Zip -Root $root -Zip $zip -VerifyPath $verify -TargetPort $Port -CloudModePort $CloudPort -Keep:$KeepExtract
    Clean-Release -Root $root
    $out.inspect_after = Inspect-Package -Root $root
    $out | ConvertTo-Json -Depth 8
  }
}
