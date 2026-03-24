$ErrorActionPreference = 'Stop'

$ports = 3000, 5100, 5101, 5102, 5103
$listeners = Get-NetTCPConnection -State Listen -ErrorAction SilentlyContinue |
  Where-Object { $_.LocalPort -in $ports } |
  Select-Object -ExpandProperty OwningProcess -Unique

foreach ($listenerPid in $listeners) {
  try {
    Stop-Process -Id $listenerPid -Force -ErrorAction Stop
  } catch {
  }
}

Start-Sleep -Seconds 2

$root = 'C:\Users\A\Downloads\strix-main2'
$juiceDir = Join-Path $root '.benchmarks\juice-shop-dist\app\juice-shop_19.2.1'
$juiceDb = Join-Path $juiceDir 'data\juiceshop.sqlite'
$juiceOut = Join-Path $root '.agents\skills\root-orchestrator-workspace\iteration-3\eval-juice-shop-deep-1\outputs'
$vampiDir = Join-Path $root '.benchmarks\vampi-runs\vuln1'
$vampiOut = Join-Path $root '.agents\skills\root-orchestrator-workspace\iteration-3\eval-vampi-deep-1\outputs'
$node = 'C:\Program Files\nodejs\node.exe'
$python = Join-Path $root '.benchmarks\VAmPI\.venv\Scripts\python.exe'

if (Test-Path $juiceDb) {
  Remove-Item -Force $juiceDb
}

$null = New-Item -ItemType Directory -Force -Path $juiceOut
$null = New-Item -ItemType Directory -Force -Path $vampiOut

$juiceProc = Start-Process -FilePath $node `
  -ArgumentList 'build\app.js' `
  -WorkingDirectory $juiceDir `
  -RedirectStandardOutput (Join-Path $juiceOut 'service.stdout.log') `
  -RedirectStandardError (Join-Path $juiceOut 'service.stderr.log') `
  -PassThru

$vampiProc = Start-Process -FilePath $python `
  -ArgumentList 'app.py' `
  -WorkingDirectory $vampiDir `
  -RedirectStandardOutput (Join-Path $vampiOut 'service.stdout.log') `
  -RedirectStandardError (Join-Path $vampiOut 'service.stderr.log') `
  -PassThru

$juiceReady = $false
$vampiReady = $false

for ($i = 0; $i -lt 40; $i++) {
  try {
    $null = Invoke-WebRequest -UseBasicParsing 'http://localhost:3000/api/Challenges' -TimeoutSec 3
    $juiceReady = $true
  } catch {
    $juiceReady = $false
  }

  try {
    $null = Invoke-WebRequest -UseBasicParsing 'http://127.0.0.1:5100/' -TimeoutSec 3
    $vampiReady = $true
  } catch {
    $vampiReady = $false
  }

  if ($juiceReady -and $vampiReady) {
    break
  }

  Start-Sleep -Seconds 2
}

if (-not $vampiReady) {
  throw 'VAmPI did not become ready on http://127.0.0.1:5100/'
}

Invoke-WebRequest -UseBasicParsing 'http://127.0.0.1:5100/createdb' -TimeoutSec 10 | Out-Null

if (-not $juiceReady) {
  throw 'Juice Shop did not become ready on http://localhost:3000/'
}

[pscustomobject]@{
  juice_pid = $juiceProc.Id
  vampi_pid = $vampiProc.Id
  juice_url = 'http://localhost:3000'
  vampi_url = 'http://127.0.0.1:5100'
  juice_log = (Join-Path $juiceOut 'service.stdout.log')
  vampi_log = (Join-Path $vampiOut 'service.stdout.log')
} | ConvertTo-Json -Compress
