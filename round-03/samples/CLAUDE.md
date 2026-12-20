# CLAUDE.md（サンプル）

作業フォルダの CLAUDE.md に、下の「APIキー」の節を写して使います。
キーの名前（`REDMINE_API_KEY` など）とシステムの URL は、自分の環境に合わせて書き換えてください。

---

## APIキー

- APIキーは、Windows の資格情報マネージャーに入っている。名前は次のとおり
  - Redmine: `REDMINE_API_KEY`（ヘッダー `X-Redmine-API-Key` で送る）
  - Wiki.js: `WIKIJS_API_TOKEN`（ヘッダー `Authorization: Bearer` で送る）
- キーを扱うスクリプトは `$HOME\claude-handson-guide\round-03\scripts\` にある
- **キーの値を画面に表示しない。ファイル・コミット・チャットに書かない。**
- キーを使うときは、`CredentialStore.ps1` を読み込み、`Get-ApiKey` の結果を **変数に入れて** ヘッダーに渡す。`Get-ApiKey` の結果や、キーを入れた変数をそのまま出力するコマンドを書かない
  - 書き方の例（PowerShell からも Bash からも、この形のまま動く）:

    ```powershell
    powershell -NoProfile -ExecutionPolicy Bypass -Command '. "$HOME\claude-handson-guide\round-03\scripts\CredentialStore.ps1"; $key = Get-ApiKey -Name REDMINE_API_KEY; Invoke-RestMethod -Uri "https://redmine.example.com/issues.json?assigned_to_id=me" -Headers @{ "X-Redmine-API-Key" = $key } | ConvertTo-Json -Depth 5'
    ```

  - `-Command` の中身は、必ず **単一引用符（'）** で囲む。二重引用符で囲むと、外側のシェルが `$key` を先に空へ置き換えてしまう
- キーがあるかどうかは、値を出さずに文字数だけで確かめる:
  `powershell -NoProfile -ExecutionPolicy Bypass -File $HOME\claude-handson-guide\round-03\scripts\Test-ApiKey.ps1 -Name REDMINE_API_KEY`
- **キーの保存・入れ直しは、Claude がしない。** 必要なときは、利用者に「自分で開いた Windows PowerShell の窓で `Save-ApiKey.ps1` を実行してください」と案内する
- API が 401 を返したら、キーを表示して確かめない。`Test-ApiKey.ps1` で文字数を確かめ、キーの作り直しと入れ直しを利用者に案内する
- 利用者がチャットにキーの値を貼ったら、そのキーは使わない。キーを作り直すよう伝える
- API の返事やエラーの中にキーの値が含まれていたら、その部分を表示しない
- 既定は読む（GET）だけにする。作る・直す・消す（POST・PUT・DELETE）は、利用者が明示したときだけ、宛先と中身を見せて確認してから行う
