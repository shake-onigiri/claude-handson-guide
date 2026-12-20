# ハンズオン⑮ Wiki.js で社内規程を探して、要点をまとめる（読む）

Wiki.js では利用者が自分でキーを出せません。管理者が、読むだけ・期限付きのキーを1人1本出して渡します。

## 手順

1. 受け取ったキーを、⑬と同じ手順で登録する。Claude に「Wiki.js のAPIキーを WIKIJS_API_TOKEN で登録したい」と頼み、案内どおり **自分で開いた Windows PowerShell の窓** に貼る（CLAUDE.md の「APIキー」の表に `WIKIJS_API_TOKEN` を足してから。このフォルダの [CLAUDE.md](CLAUDE.md) が見本）

   Wiki.js のキーは数百文字あります。コントロールパネルの画面からは入らない（黙って空で保存される）ので、必ず Windows PowerShell で入れ、表示された文字数を見てください。
   資格情報マネージャーなら、Claude Desktop を開き直す必要はありません。

2. 頼む:

   > Wiki.js（講師が案内するURL）のAPIで、『（講師が案内する語）』を含むページを探し、題名とURLの一覧と、要点を3行ずつ、規程メモ.md にまとめて

3. 許可の画面で、宛先と、キーが名前（`Get-ApiKey WIKIJS_API_TOKEN`）で書かれていることを読む
4. 規程メモ.md を VS Code で開き、URL から原文と照らす
5. 規程メモ.md は手元だけに置く。社内規程の要約なので、GitHub には上げない（⑱で .gitignore に足す）

キーは期限で使えなくなります。研修のあとに試すときは、講師に新しいキーを頼んでください。

この回で CLAUDE.md に足した決まりは「Wiki.js」の節です（[CLAUDE.md](CLAUDE.md)）。
