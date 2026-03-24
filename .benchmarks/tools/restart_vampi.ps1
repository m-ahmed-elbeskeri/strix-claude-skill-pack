$ErrorActionPreference = 'Stop'

$root = 'C:\Users\A\Downloads\strix-main2'
$targetPort = 5100
$listeners = Get-NetTCPConnection -State Listen -ErrorAction SilentlyContinue |
  Where-Object { $_.LocalPort -eq $targetPort } |
  Select-Object -ExpandProperty OwningProcess -Unique

foreach ($listenerPid in $listeners) {
  try {
    Stop-Process -Id $listenerPid -Force -ErrorAction Stop
  } catch {
  }
}

Start-Sleep -Seconds 2

$vampiDir = Join-Path $root '.benchmarks\vampi-runs\vuln1'
$vampiOut = Join-Path $root '.agents\skills\root-orchestrator-workspace\iteration-3\eval-vampi-deep-1\outputs'
$python = Join-Path $root '.benchmarks\VAmPI\.venv\Scripts\python.exe'

$null = New-Item -ItemType Directory -Force -Path $vampiOut

$vampiProc = Start-Process -FilePath $python `
  -ArgumentList 'app.py' `
  -WorkingDirectory $vampiDir `
  -RedirectStandardOutput (Join-Path $vampiOut 'service.stdout.log') `
  -RedirectStandardError (Join-Path $vampiOut 'service.stderr.log') `
  -PassThru

$ready = $false
for ($i = 0; $i -lt 40; $i++) {
  try {
    $null = Invoke-WebRequest -UseBasicParsing 'http://127.0.0.1:5100/' -TimeoutSec 3
    $ready = $true
    break
  } catch {
    Start-Sleep -Seconds 2
  }
}

if (-not $ready) {
  throw 'VAmPI did not become ready on http://127.0.0.1:5100/'
}

Invoke-WebRequest -UseBasicParsing 'http://127.0.0.1:5100/createdb' -TimeoutSec 10 | Out-Null

[pscustomobject]@{
  vampi_pid = $vampiProc.Id
  vampi_url = 'http://127.0.0.1:5100'
  vampi_log = (Join-Path $vampiOut 'service.stdout.log')
} | ConvertTo-Json -Compress
