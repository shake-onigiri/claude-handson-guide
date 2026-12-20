# 第3回 フォルダの外へ

記録する（Git）・共有の棚に置く（GitHub）・社内のシステムとつなぐ（API）・ブラウザを任せる（Claude in Chrome）。
ハンズオンごとにフォルダを分けています。番号は第1回・第2回からの続きです。

| ハンズオン | 中身 |
|---|---|
| [⑫ 公開ページを集めて表にする](handson-12-browser/) | Claude in Chrome で公開ページを読み、出典つきの表を保存する |
| [⑬ Redmine のチケットを一覧にする（GET）](handson-13-redmine-read/) | APIキーを資格情報マネージャーにしまい、API で読む |
| [⑭ 練習用プロジェクトにチケットを作る（POST）](handson-14-redmine-create/) | API で作る。練習用の場所でだけ |
| [⑮ Wiki.js で規程を探してまとめる](handson-15-wikijs-read/) | 管理者から受け取ったキーで、API で読む |
| [⑯ 記録して、壊して、戻す](handson-16-git/) | Git で記録し、元に戻す |
| [⑰ 2つのファイルをメモ帳で開き比べる](handson-17-text-binary/) | テキストとバイナリの違いを自分の目で見る |
| [⑱ GitHub に上げる](handson-18-github/) | 上げないものを .gitignore で外し、非公開のリポジトリに上げる |

## 各フォルダの CLAUDE.md

各フォルダの `CLAUDE.md` は、**そのハンズオンを終えたときの、claude-hands-on の CLAUDE.md の見本** です。
⑫から順に、そのハンズオンまでに足した決まりを積み上げています（第2回までの決まりは含めていません）。自分の CLAUDE.md と見比べて、足りない節を写して使ってください。

## APIキーについて

APIキーは、Windows の資格情報マネージャーに **Windows PowerShell で** 登録します。登録のルールと手順は、⑬以降の各フォルダの CLAUDE.md の「APIキー」の節に最初から書いてあり、Claude がその手順で案内します（人向けの説明は⑬の [windows-credential-setup.md](handson-13-redmine-read/windows-credential-setup.md)）。
コントロールパネルの画面から入れると、長いキー（Wiki.js など）が黙って空で保存されることがあるためです。
