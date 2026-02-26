# GBA Vault — Engine Setup (Windows PowerShell)
# Run this in your project folder, then upload js/ to GitHub

Write-Host "=== GBA Vault Engine Setup ===" -ForegroundColor Cyan
Write-Host ""

New-Item -ItemType Directory -Force -Path "js/video" | Out-Null

$base = "https://raw.githubusercontent.com/andychase/gbajs2/master/js"
$files = @(
  "util.js","core.js","arm.js","thumb.js","mmu.js",
  "io.js","audio.js","video.js",
  "video/proxy.js","video/software.js","video/worker.js",
  "irq.js","keypad.js","sio.js","savedata.js","gpio.js","gba.js"
)

$failed = 0
foreach ($f in $files) {
  $out = "js/$f"
  $url = "$base/$f"
  Write-Host -NoNewline ("  {0,-22}" -f $f)
  try {
    Invoke-WebRequest -Uri $url -OutFile $out -TimeoutSec 20 -ErrorAction Stop | Out-Null
    $sz = (Get-Item $out).Length
    Write-Host "✓  ($sz bytes)" -ForegroundColor Green
  } catch {
    Write-Host "✗  FAILED" -ForegroundColor Red
    $failed++
  }
}

Write-Host ""
if ($failed -eq 0) {
  Write-Host "✓ All 17 files downloaded! Upload the js/ folder to GitHub." -ForegroundColor Green
} else {
  Write-Host "✗ $failed file(s) failed." -ForegroundColor Red
  exit 1
}
