# ハンズオン⑬ Redmine の自分のチケットを一覧にする（読む＝GET）

Claude Code に Redmine の API を使わせて、自分が担当のチケットを Excel の一覧にします。
APIキーは Windows の資格情報マネージャーにしまい、Claude には名前だけを教えます。

## 先にやること: APIキーをしまう

[windows-credential-setup.md](windows-credential-setup.md) の手順 1〜5 で、Redmine のキーを `REDMINE_API_KEY` という名前で入れます。
保存は、自分で開いた Windows PowerShell の窓で、自分の手で行います（Claude に頼まない）。

## 手順

1. Claude に「CLAUDE.md に、APIキーの決まりを足して」と頼み、許可する（足す中身は [CLAUDE.md](CLAUDE.md) の「APIキー」「API の使い方」の節）
2. 一覧を頼む:

   > Redmine（講師が案内するURL）のAPIで、自分が担当の未完了のチケットを一覧にして、チケット一覧.xlsx に保存して

3. 許可の画面で、3つを読んでから許可する
   - 宛先: Redmine の URL
   - 何を: GET（読む）
   - キー: `Get-ApiKey -Name REDMINE_API_KEY`（名前）だけで、キーの値が書かれていない
4. チケット一覧.xlsx を開き、Redmine の画面の「自分の担当」と件数が合うか見る
5. スクリプトにする:

   > 今のやり方を、繰り返し使えるスクリプトにして。チケット一覧.ps1 で保存して

6. できたスクリプトを開き、キーが名前（`Get-ApiKey -Name REDMINE_API_KEY`）だけで、値が無いことを見る

## 終わった人は

「期限が過ぎているものだけにして」と頼み直す。

## このフォルダのファイル

| ファイル | 中身 |
|---|---|
| [CLAUDE.md](CLAUDE.md) | ⑬を終えたときの CLAUDE.md の見本 |
| [windows-credential-setup.md](windows-credential-setup.md) | APIキーを資格情報マネージャーに入れる手順（PowerShell で） |
| [scripts/](scripts/) | キーを入れる・確かめる・消すスクリプトと、Claude が使う `Get-ApiKey`。⑭・⑮でも使う |
