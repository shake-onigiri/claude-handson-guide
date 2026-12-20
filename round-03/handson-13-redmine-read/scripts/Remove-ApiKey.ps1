# Remove-ApiKey.ps1
# 使わなくなったキーを、資格情報マネージャーから消す。
# （システム側のキーは消えません。漏れたかもしれないときは、システム側でもキーを無効にしてください）
#
#   powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\Remove-ApiKey.ps1 -Name REDMINE_API_KEY

param(
    [Parameter(Mandatory)][string]$Name
)

. (Join-Path $PSScriptRoot 'CredentialStore.ps1')
Assert-ApiKeyName $Name

if ([ClaudeHandsOn.CredStore]::Delete($Name)) {
    Write-Host "消しました: $Name" -ForegroundColor Green
} else {
    Write-Host "$Name は、もともとありませんでした。"
}
