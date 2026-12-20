# APIキーを Windows の資格情報マネージャーに入れる（PowerShell で）

Claude Code から社内システムの API を使うときに、APIキーを安全にしまっておく手順です。
キーは Windows の **資格情報マネージャー** に入れます。Claude には **キーの名前だけ** を教えます。

- 対象: Windows 10 / 11。Windows に最初から入っている **Windows PowerShell** を使います
- 管理者の権限は要りません
- 入れる操作は、**自分で開いた PowerShell の窓で、自分の手で** 行います。Claude には頼みません

---

## なぜ資格情報マネージャーなのか

| 置き場所 | 判定 | 理由 |
|---|---|---|
| チャットに貼る | × | 会話の記録に残る |
| CLAUDE.md・スクリプト・.env に書く | × | ファイルが Git や Google ドライブに乗って広がる |
| Windows のユーザー環境変数 | △ | 暗号化されない。入れたあと、アプリを完全に終了して開き直さないと見えない |
| **Windows の資格情報マネージャー** | **○** | Windows が暗号化してしまう。入れた直後から使え、アプリを開き直さなくてよい |

> 資格情報マネージャーでも、**同じ Windows ユーザーで動くプログラムなら読めます。**
> PC を離れるときはロックする（Windows キー + L）、知らないソフトを入れない、は変わりません。

## なぜ画面（コントロールパネル）からではなく PowerShell で入れるのか

資格情報マネージャーには「汎用資格情報の追加」という画面もあります。ただし、**パスワード欄に入る長さに上限があります。**
試したところ、257 文字までは入りましたが、512 文字以上は **貼り付けが黙って無視され、そのまま OK を押すと空（0 文字）で保存されました**。エラーは出ません。

Redmine のキー（40 文字）は画面からでも入りますが、Wiki.js のキーのように数百文字になるものは入らないことがあります。
そこで、長さに関係なく入り、入った文字数をその場で確かめられる **PowerShell のスクリプト** で入れます。

---

## 手順

### 1. このリポジトリを手元に置く（最初の1回だけ）

スタートメニューで「**Windows PowerShell**」と打って開き、次を 1 行ずつ実行します。

```powershell
cd $HOME
git clone https://github.com/shake-onigiri/claude-handson-guide.git
cd $HOME\claude-handson-guide\round-03\handson-13-redmine-read
```

> Git が無い場合は、GitHub のページの「Code」→「Download ZIP」で取って展開し、できたフォルダの名前を `claude-handson-guide` にして `C:\Users\<あなたのユーザー名>\` に置いてください。
> このリポジトリにはキーは入っていません。入るのはスクリプトだけです。

### 2. システムの画面でキーをコピーする

- Redmine: 右上の「個人設定」→ 右の欄の「APIアクセスキー」の「表示」→ 出てきた文字列をコピー
- Wiki.js など、管理者からキーを受け取る場合: 指示された方法で受け取り、コピー

> **キーを表示している画面を、画面共有に映さないでください。**

### 3. PowerShell でキーを保存する

手順 1 の窓（場所が `claude-handson-guide\round-03\handson-13-redmine-read`）で、次を実行します。`REDMINE_API_KEY` はキーの名前です。

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\Save-ApiKey.ps1 -Name REDMINE_API_KEY
```

1. 「REDMINE_API_KEY のキーを貼り付けて Enter を押してください」と出ます
2. 窓の中で **右クリック**（または Ctrl + V）して貼り付けます。文字は `*` で隠れます
3. **Enter** を押します
4. 「**保存しました: REDMINE_API_KEY（40 文字）**」と出れば完了です

**文字数を必ず見てください。** Redmine のキーなら 40 文字です。違っていたら、コピーし直して、同じコマンドをもう一度実行します（上書きされます）。

> `-ExecutionPolicy Bypass` は「このスクリプトを、この1回だけ実行してよい」という意味です。PC の設定は変わりません。

Wiki.js のキーなら、名前を変えて同じように入れます。

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\Save-ApiKey.ps1 -Name WIKIJS_API_TOKEN
```

### 4. クリップボードの履歴からキーを消す

Windows の「クリップボードの履歴」がオンだと、コピーしたキーが履歴に残ります。

1. **Windows キー + V** を押す
2. キーの項目の「…」→ ごみ箱のマーク（削除）を押す。または「すべてクリア」

### 5. 入っているか確かめる（値は出ない）

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\Test-ApiKey.ps1 -Name REDMINE_API_KEY
```

「REDMINE_API_KEY は入っています（40 文字）」と出れば OK です。

名前の一覧だけを見たいときは、Windows 標準のコマンドでも確かめられます（値は出ません）。

```powershell
cmdkey /list:REDMINE_API_KEY
```

### 6. Claude にキーの名前と使い方を教える

作業フォルダの CLAUDE.md に、[CLAUDE.md](CLAUDE.md) の「APIキー」の節を写します。
Claude は `Get-ApiKey` でキーを変数に入れ、その変数を API に渡します。コマンドにも画面にも、キーの値は出ません。

Claude が許可を求めてきたら、コマンドの中に **キーの値そのものが書かれていないか** を読んでから許可してください。書かれていたら「拒否」します。

---

## キーを作り直す・消す

- **作り直したとき**（Redmine の「リセット」など）: 手順 3 を同じ名前でもう一度。古い値は上書きされます
- **使わなくなったとき**:

  ```powershell
  powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\Remove-ApiKey.ps1 -Name REDMINE_API_KEY
  ```

  これは PC の中のキーを消すだけです。**漏れたかもしれないときは、システム側でもキーを無効にしてください**（Redmine はリセット、Wiki.js は管理者へ連絡）。

## してはいけないこと

- キーをチャットに貼る（貼ってしまったら、そのキーは作り直す）
- `cmdkey /pass:キーの値` のように、**コマンドの中にキーを書く**（PowerShell の履歴に残る）
- Claude に「キーを表示して確かめて」と頼む（確かめるのは文字数だけ。手順 5）
- キーの保存を Claude に頼む（保存は自分の窓で、自分の手で）

## うまくいかないとき

| こうなった | こうする |
|---|---|
| 「このシステムではスクリプトの実行が無効になっているため…」 | コマンドを `powershell -NoProfile -ExecutionPolicy Bypass -File …` の形で打っているか確かめる。それでも出るなら、会社の管理で止められているので情シスへ |
| `Add-Type` のエラーが出る | 会社の管理で PowerShell の機能が絞られている可能性がある。情シスへ |
| 貼り付けても `*` が出ない | 窓の中を一度クリックしてから右クリック。キーをコピーし直す |
| 文字数が合わない | 前後の余計な空白は自動で除いている。キーの一部しかコピーできていないことが多いので、コピーし直す |
| Claude が「キーがありません」と言う | 手順 5 で、名前のつづり（大文字・小文字・`_`）が CLAUDE.md と同じか確かめる |
| API が 401（認証の失敗）を返す | キーを表示して確かめない。手順 5 で文字数を確かめ、キーを作り直して手順 3 からやり直す |
