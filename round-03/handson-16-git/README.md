# ハンズオン⑯ 記録して、壊して、戻す

claude-hands-on を Git で管理し、記録（コミット）して、変えて、元に戻します。
戻せるとわかれば、Claude に直させるのが怖くなくなります。

## 手順

1. 決まりのファイルだけを、コミットしてもらう:

   > このフォルダをGitで管理して。CLAUDE.md・memo.md・.claude だけをコミットして

2. 何を・どこで、を読んでから許可する。名前とメールの設定を聞かれたら許可する
3. ターミナルで `git status` を打つ。名簿・Excel・Word や、前のハンズオンで作ったファイルが「Untracked files」（まだ記録していない）と出る。これでよい
4. 文体を変えてもらう:

   > CLAUDE.mdの文体を『だ・である』に変えて

   もう一度 `git status`。`modified: CLAUDE.md`（変わった）と出る
5. 戻してもらう:

   > さっきコミットした状態に戻して

   `cat CLAUDE.md` で、です・ますに戻ったかを確かめる

## 終わった人は

「さっきの変更の差分を見せて」と頼み、差分（diff）を自分の画面で見る。

## git status の返事で覚える英語

| 英語 | 意味 |
|---|---|
| nothing to commit | 記録していない変更も、新しいファイルもない |
| Changes not staged for commit / modified | コミットしていない変更がある |
| Untracked files | まだ記録していないファイル |

名簿や実データは、最初から記録に入れません。一度記録すると、あとで外しても履歴に残り、GitHub に上がってしまいます。

この回で CLAUDE.md に足した決まりは「Git」の節です（[CLAUDE.md](CLAUDE.md)）。
