# Save-ApiKey.ps1
# APIキーを、画面に表示せずに受け取り、Windows の資格情報マネージャーへ保存する。
# 同じ名前で実行し直すと、新しい値で上書きする（キーを作り直したとき）。
#
#   powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\Save-ApiKey.ps1 -Name REDMINE_API_KEY

param(
    [Parameter(Mandatory)][string]$Name
)

. (Join-Path $PSScriptRoot 'CredentialStore.ps1')
Assert-ApiKeyName $Name

$secure = Read-Host -AsSecureString "$Name のキーを貼り付けて Enter を押してください（文字は * で隠れます）"
$bstr = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($secure)
try {
    $plain = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($bstr).Trim()
    if ($plain.Length -eq 0) {
        Write-Host '何も入力されなかったので、保存しませんでした。' -ForegroundColor Yellow
        exit 1
    }
    [ClaudeHandsOn.CredStore]::Write($Name, 'apikey', $plain)
    Write-Host "保存しました: $Name（$($plain.Length) 文字）" -ForegroundColor Green
    Write-Host 'クリップボードの履歴（Windows キー + V）に、コピーしたキーが残っていたら消してください。'
}
finally {
    [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($bstr)
    $plain = $null
}
