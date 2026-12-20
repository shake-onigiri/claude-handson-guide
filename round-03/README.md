# 第3回 APIキーを Windows の資格情報マネージャーにしまう

Claude Code（Windows）から社内システムの API を使うときに、APIキーを **Windows の資格情報マネージャー** にしまい、
Claude には **キーの名前だけ** を教えるための手順とスクリプトです。

| ファイル | 中身 |
|---|---|
| [windows-credential-setup.md](windows-credential-setup.md) | **手順書。まずこれを読む。** PowerShell でキーを入れる・確かめる・消す |
| [samples/CLAUDE.md](samples/CLAUDE.md) | 作業フォルダの CLAUDE.md に写す「APIキー」の節のサンプル |
| [scripts/Save-ApiKey.ps1](scripts/Save-ApiKey.ps1) | キーを、画面に出さずに受け取って保存する |
| [scripts/Test-ApiKey.ps1](scripts/Test-ApiKey.ps1) | キーがあるかを、値を出さずに文字数だけで確かめる |
| [scripts/Remove-ApiKey.ps1](scripts/Remove-ApiKey.ps1) | 使わなくなったキーを消す |
| [scripts/CredentialStore.ps1](scripts/CredentialStore.ps1) | 上の3つと Claude が使う関数（`Get-ApiKey` など） |

- このリポジトリに、キーや社内の情報は入っていません
- 管理者の権限は要りません。Windows に最初から入っている Windows PowerShell 5.1 で動きます
- スクリプトは Windows の標準の仕組み（`advapi32.dll` の `CredWrite` / `CredRead` / `CredDelete`）を呼ぶだけで、ネットワークには何も送りません
