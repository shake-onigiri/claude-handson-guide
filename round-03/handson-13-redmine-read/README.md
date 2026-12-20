# ハンズオン⑬ Redmine の自分のチケットを一覧にする（読む＝GET）

Claude Code に Redmine の API を使わせて、自分が担当のチケットを Excel の一覧にします。
APIキーは Windows の資格情報マネージャーに **Windows PowerShell で** 登録し、Claude には名前だけを教えます。
登録のルールと手順は、[CLAUDE.md](CLAUDE.md) の「APIキー」の節に最初から書いてあります。

## 手順

1. claude-hands-on の CLAUDE.md に、このフォルダの [CLAUDE.md](CLAUDE.md) の「APIキー」「API の使い方」の節と、最後の「ApiKey.ps1 の中身」を足す（Claude に「この CLAUDE.md の APIキーの節を、claude-hands-on の CLAUDE.md に足して」と頼み、許可する）
2. キーを登録する。Claude に頼む:

   > Redmine のAPIキーを登録したい

   Claude が CLAUDE.md の手順で案内します。キーは **自分で開いた Windows PowerShell の窓** に貼り、表示された文字数（40）を Claude に伝えます。終わったら Windows キー + V でクリップボードの履歴から消します（詳しくは [windows-credential-setup.md](windows-credential-setup.md)）
3. 一覧を頼む:

   > Redmine（講師が案内するURL）のAPIで、自分が担当の未完了のチケットを一覧にして、チケット一覧.xlsx に保存して

4. 許可の画面で、3つを読んでから許可する
   - 宛先: Redmine の URL
   - 何を: GET（読む）
   - キー: `Get-ApiKey REDMINE_API_KEY`（名前）だけで、キーの値が書かれていない
5. チケット一覧.xlsx を開き、Redmine の画面の「自分の担当」と件数が合うか見る
6. スクリプトにする:

   > 今のやり方を、繰り返し使えるスクリプトにして。チケット一覧.ps1 で保存して

7. できたスクリプトを開き、キーが名前（`Get-ApiKey REDMINE_API_KEY`）だけで、値が無いことを見る

## 終わった人は

「期限が過ぎているものだけにして」と頼み直す。

## このフォルダのファイル

| ファイル | 中身 |
|---|---|
| [CLAUDE.md](CLAUDE.md) | ⑬を終えたときの CLAUDE.md の見本。APIキーの登録のルール・手順と、登録に使う ApiKey.ps1 の中身を含む |
| [windows-credential-setup.md](windows-credential-setup.md) | 人が読むための説明（なぜ資格情報マネージャーか、なぜ画面でなく PowerShell か、登録の流れ） |
