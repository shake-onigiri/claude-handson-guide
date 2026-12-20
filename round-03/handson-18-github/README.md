# ハンズオン⑱ 名簿などを .gitignore で外し、スクリプトと一緒に GitHub に上げる

claude-hands-on を、自分の GitHub の **非公開（Private）** のリポジトリに上げます。上げてはいけないものは、先に外します。

## 手順

1. .gitignore を作ってもらう:

   > 名簿.csv・Excel・Word・規程メモ.md をGitが記録しないよう .gitignore を作って、コミットして

   `git status` で、名簿などが出てこなければよい。できあがりの見本は [gitignore.sample](gitignore.sample)
2. スクリプトと頼む文を記録する:

   > チケット一覧.ps1 と 頼む文.md をコミットする前に、差分を見せて

   差分にキーの値が無い（`Get-ApiKey -Name REDMINE_API_KEY` のような名前だけ）のを見てから、コミットしてもらう。コミットした後では差分に何も出ないので、順番が大事です
3. GitHub に上げてと頼む:

   > GitHubの claude-hands-on（非公開）に上げて。（ここに、作ったリポジトリのURLを貼る）

4. ブラウザが開いたら、自分でサインインし「Authorize」を押す。誰が（Git Credential Manager）・何を（リポジトリへの読み書き）を読んでから押す

## 終わった人は

CLAUDE.md を少し直してコミット → もう一度上げる。

## 守ること

- リポジトリは必ず非公開（Private）で作る
- サインインと Authorize は自分で押す。パスワードを Claude に入れさせない

この回で CLAUDE.md に足した決まりは「GitHub」の節です（[CLAUDE.md](CLAUDE.md)）。
