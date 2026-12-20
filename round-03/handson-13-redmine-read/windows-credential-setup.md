# APIキーを Windows の資格情報マネージャーに登録する（Windows PowerShell で）

Claude Code から API を使うときの、APIキーのしまい方です。
**登録のルールと手順は、すべて [CLAUDE.md](CLAUDE.md) の「APIキー」の節に書いてあります。** CLAUDE.md を作業フォルダに置いておけば、Claude が毎回その手順で案内します。
このページは、人が読むための説明です。

- 対象: Windows 10 / 11。最初から入っている **Windows PowerShell** を使います。管理者の権限は要りません
- キーの入力は、**自分で開いた Windows PowerShell の窓で、自分の手で** 行います。キーの値は Claude に渡しません

## なぜ資格情報マネージャーなのか

| 置き場所 | 判定 | 理由 |
|---|---|---|
| チャットに貼る | × | 会話の記録に残る |
| CLAUDE.md・スクリプト・.env に書く | × | ファイルが Git や Google ドライブに乗って広がる |
| Windows のユーザー環境変数 | △ | 暗号化されない。入れたあと、Claude Desktop をタスクトレイから完全に終了して開き直さないと見えない |
| **Windows の資格情報マネージャー** | **○** | Windows が暗号化してしまう。入れた直後から使え、開き直さなくてよい |

> 資格情報マネージャーでも、**同じ Windows ユーザーで動くプログラムなら読めます。** PC を離れるときはロックする（Windows キー + L）、知らないソフトを入れない、は変わりません。

## なぜ画面（コントロールパネル）からではなく Windows PowerShell で入れるのか

資格情報マネージャーの「汎用資格情報の追加」の画面は、パスワード欄に入る長さに上限があります。
試したところ、257 文字までは入りましたが、512 文字以上は **貼り付けが黙って無視され、そのまま OK を押すと空（0 文字）で保存されました**。エラーは出ません。
Redmine のキー（40 文字）は入りますが、Wiki.js のキーのように数百文字になるものは入りません。そこで、長さに関係なく入り、入った文字数をその場で確かめられる Windows PowerShell で入れます。

## 登録の流れ（CLAUDE.md に書いてあるとおり）

1. Claude に「Redmine のAPIキーを登録したい」と言う
2. Claude が、作業フォルダの外（`C:\Users\<あなた>\.apikey\`）に `ApiKey.ps1` を置く。中身は CLAUDE.md の最後にあり、キーの値は入らない
3. Claude が示す1行を、**スタートメニューで「Windows PowerShell」と打って開いた窓** に貼り付けて Enter

   ```powershell
   powershell -NoProfile -ExecutionPolicy Bypass -File "$HOME\.apikey\ApiKey.ps1" -Action Save -Name REDMINE_API_KEY
   ```

4. システムの画面でキーをコピーし、窓の中で **右クリック**（貼り付け）→ **Enter**。文字は `*` で隠れる
5. `Saved REDMINE_API_KEY (40 characters).` のように出る。**文字数を Claude に伝える**（Redmine なら 40）。違えばコピーし直して、同じ1行をもう一度（上書きされる）
6. **Windows キー + V** でクリップボードの履歴を開き、コピーしたキーを削除する
7. Claude が、値を出さずに「あるか・何文字か」だけを確かめる

> `-ExecutionPolicy Bypass` は「このスクリプトを、この1回だけ実行してよい」という意味です。PC の設定は変わりません。
> キーを表示している画面は、画面共有に映さないでください。

## 確かめる・消す（自分で打つとき）

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File "$HOME\.apikey\ApiKey.ps1" -Action Test -Name REDMINE_API_KEY
powershell -NoProfile -ExecutionPolicy Bypass -File "$HOME\.apikey\ApiKey.ps1" -Action Remove -Name REDMINE_API_KEY
```

消すのは PC の中のキーだけです。**漏れたかもしれないときは、システム側でもキーを無効にしてください**（Redmine は 個人設定 → APIアクセスキー → リセット。Wiki.js は管理者へ）。

## 実務で使うとき

[CLAUDE.md](CLAUDE.md) の「APIキー」の節と「ApiKey.ps1 の中身」を、自分の作業フォルダの CLAUDE.md に写します。
名前の表（`REDMINE_API_KEY` など）を、使うシステムに合わせて書き換えれば、そのまま使えます。

## してはいけないこと

- キーをチャットに貼る（貼ってしまったら、そのキーはシステム側で作り直す）
- `cmdkey /pass:キーの値` のように、**コマンドの中にキーを書く**（履歴に残る）
- Claude に「キーを表示して確かめて」と頼む（確かめるのは文字数だけ）
- 登録の1行を、Claude のターミナルで実行させる（キーは自分の窓で入れる）
