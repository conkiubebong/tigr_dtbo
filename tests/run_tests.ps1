# Runs every test of tigr_dtbo from a clean checkout.
# Usage: powershell -NoProfile -ExecutionPolicy Bypass -File tests\run_tests.ps1 [-Daomai PATH]
# test_dtbo.tg is pure logic (interpreter). test_files.tg touches the disk: it needs tigr_fs and
# tigr_win32 (installed into a scratch project) and checks real images when they exist on this machine.
param([string]$Daomai = 'daomai')
$root = Split-Path $PSScriptRoot -Parent
$out = Join-Path ([IO.Path]::GetTempPath()) ('tigr_dtbo-tests-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory $out | Out-Null
$failed = 0

& $Daomai run --path $root (Join-Path $PSScriptRoot 'test_dtbo.tg')
if ($LASTEXITCODE -ne 0) { Write-Host 'FAILED test_dtbo'; $failed++ }

Push-Location $out
try {
    & $Daomai install tigr_fs-0.2.2
    & $Daomai install tigr_win32-0.2.2
    if ($LASTEXITCODE -ne 0) { Write-Host 'FAILED installing dependencies'; $failed++ }
    else {
        $exe = Join-Path $out 'test_files.exe'
        & $Daomai build (Join-Path $PSScriptRoot 'test_files.tg') --path $root --path (Join-Path $out 'modules\tigr_fs') --path (Join-Path $out 'modules\tigr_win32') --target=windows -o $exe
        if ($LASTEXITCODE -ne 0) { Write-Host 'FAILED test_files (build)'; $failed++ }
        else {
            & $exe
            if ($LASTEXITCODE -ne 0) { Write-Host "FAILED test_files (exit $LASTEXITCODE)"; $failed++ }
        }
    }
} finally { Pop-Location }

Remove-Item -Recurse -Force $out
if ($failed -gt 0) { Write-Host "FAILED: $failed step(s)"; exit 1 }
Write-Host 'ALL TEST FILES PASSED'
exit 0
