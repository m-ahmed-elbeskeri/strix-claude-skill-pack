param(
  [Parameter(Mandatory = $true)]
  [string]$InstanceDir,

  [Parameter(Mandatory = $true)]
  [int]$Port
)

$ErrorActionPreference = 'Stop'

$root = 'C:\Users\A\Downloads\strix-main2'
$listeners = Get-NetTCPConnection -State Listen -ErrorAction SilentlyContinue |
  Where-Object { $_.LocalPort -eq $Port } |
  Select-Object -ExpandProperty OwningProcess -Unique

foreach ($listenerPid in $listeners) {
  try {
    Stop-Process -Id $listenerPid -Force -ErrorAction Stop
  } catch {
  }
}

Start-Sleep -Seconds 2

$python = Join-Path $root '.benchmarks\VAmPI\.venv\Scripts\python.exe'
$outDir = Join-Path $root ".agents\skills\root-orchestrator-workspace\iteration-3\eval-vampi-deep-1\outputs"
$null = New-Item -ItemType Directory -Force -Path $outDir

$proc = Start-Process -FilePath $python `
  -ArgumentList 'app.py' `
  -WorkingDirectory $InstanceDir `
  -RedirectStandardOutput (Join-Path $outDir "service-$Port.stdout.log") `
  -RedirectStandardError (Join-Path $outDir "service-$Port.stderr.log") `
  -PassThru

$ready = $false
for ($i = 0; $i -lt 40; $i++) {
  try {
    $null = Invoke-WebRequest -UseBasicParsing "http://127.0.0.1:$Port/" -TimeoutSec 3
    $ready = $true
    break
  } catch {
    Start-Sleep -Seconds 2
  }
}

if (-not $ready) {
  throw "VAmPI did not become ready on http://127.0.0.1:$Port/"
}

[pscustomobject]@{
  vampi_pid = $proc.Id
  vampi_url = "http://127.0.0.1:$Port"
  vampi_log = (Join-Path $outDir "service-$Port.stdout.log")
} | ConvertTo-Json -Compress
