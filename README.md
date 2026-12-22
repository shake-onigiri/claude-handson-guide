# claude-handson-guide

Claude ハンズオン研修の副読本です。研修のあとに読み返し、手順や見本をそのまま使えるように置いています。

| 回 | 中身 |
|---|---|
| [第1回](round-01/) | Claude Desktop を使い始める。ハンズオン①〜⑥（チャット・アーティファクト・スキル・コネクタ・プロジェクト）の頼み方の文と、練習用のファイル。GitHub の見方も |
| [第2回](round-02/) | 自分のフォルダで、Claudeに作らせる。ハンズオン⑦〜⑪（ターミナル・コードの画面・Markdown・CLAUDE.md・settings.json）の手順と、練習用のファイル・⑩で使う CLAUDE.md |
| [第3回](round-03/) | フォルダの外へ。ハンズオン⑫〜⑱（ブラウザ・API・Git・GitHub）の手順と、各ハンズオンの CLAUDE.md の見本 |
| [第4回](round-04/) | 業務のシステムに MCP でつなぐ。ハンズオン⑲（freee 会計に、Claude Desktop と Claude Code でつなぎ、自分の申請を読む）の手順と、CLAUDE.md・settings.json の見本 |

- このリポジトリに、APIキー・パスワードや社内の情報は入っていません。見本の URL は `example.com` です
- ブラウザで見るだけなら、GitHub のアカウントは要りません
- 手元に置くとき（Windows PowerShell。Git を使うのは第3回から）:

  ```powershell
  cd $HOME
  git clone https://github.com/shake-onigiri/claude-handson-guide.git
  ```

  すでに置いてあるときは、最新にします:

  ```powershell
  cd $HOME\claude-handson-guide
  git pull
  ```
