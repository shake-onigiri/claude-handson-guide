# Test-ApiKey.ps1
# キーが資格情報マネージャーに入っているかを、値を出さずに確かめる（あるか・何文字か）。
#
#   powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\Test-ApiKey.ps1 -Name REDMINE_API_KEY

param(
    [Parameter(Mandatory)][string]$Name
)

. (Join-Path $PSScriptRoot 'CredentialStore.ps1')
$r = Test-ApiKey -Name $Name

if (-not $r.Found) {
    Write-Host "$Name はありません。Save-ApiKey.ps1 で入れてください。" -ForegroundColor Yellow
    exit 1
}
if ($r.Length -eq 0) {
    Write-Host "$Name は空（0 文字）で保存されています。Save-ApiKey.ps1 で入れ直してください。" -ForegroundColor Yellow
    exit 1
}
Write-Host "$Name は入っています（$($r.Length) 文字）。" -ForegroundColor Green
