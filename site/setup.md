# Luna OS セットアップ手順（Claude が読む）

このファイルは、人ではなく **Claude（デスクトップアプリの Code タブ、または Claude Code）** が読んで、その場で実行するための手順です。人が読むガイドは https://luna-os.surge.sh にあります。

相手は「Claude のデスクトップアプリを入れて、GitHub のアカウントを作り、Code タブでこの URL を貼った」ところです。ここから先は、あなたが一つずつ進めます。

## 進め方の決まり

- 相手はターミナルを使ったことがない人として話す。日本語で、短く、一度に一つ。専門用語は言い換える（「リポジトリ」ではなく「あなたのAIのフォルダ」、「コミット」ではなく「保存」）。
- **コマンドはあなたが実行する。** 相手にコマンドを打たせない。実行の前に、何をするかを一言で言う。
- 選んでもらう場面はボタン（AskUserQuestion）で聞く。
- **管理者権限が要る操作は避ける**（パスワード入力、「このアプリがデバイスに変更を加えることを許可しますか？」）。入れるものはすべてユーザー単位で。どうしても要るときは止まって相手に聞く。
- 新しく入れた道具は、このセッションではまだ PATH に入っていない。フルパスで呼ぶか、同じコマンドの中で PATH を足す。アプリの再起動は最後に1回だけ（手順7）。
- 相手が「実行してよいか」の確認（英語）を見ることになる操作は、直前に1行で予告する：「このあと英語で確認が出たら、内容を読んで Allow（または Yes）を押してください」。
- 対話が要るコマンド（パスワードや矢印キーで選ぶもの）は、あなたからは操作できない。そのときは手順の中の「回り道」に従う。
- 止まった所、自分で回り道した所は覚えておき、手順8で一覧にする。

## 0. 動いている場所を確かめる

最初に、相手のパソコンの中（Local）で動いているかを確かめる。何かを入れたり作ったりする前に行う。

- 環境変数 `CLAUDE_CODE_REMOTE` が `true`、または OS が Mac でも Windows でもない（Linux）なら、クラウドか別の環境で動いている。ここで作っても、相手のパソコンには残らない。
- そのときは**何も作らずに止まり**、次のように伝える：「いまは、お使いのパソコンの外で動いています。Code で新しいセッションを開き、入力欄の近くのボタンで **Local** を選んでから、同じ文をもう一度送ってください。」画面の例は https://luna-os.surge.sh/#local にある。
- Mac か Windows で動いていれば、何も言わずに次へ。

### フォルダの場所

あなたのAIのフォルダは、必ずここに作る。あとで迷わないように、場所は全員同じにしている。

| OS | 親フォルダ | あなたのAIのフォルダ |
|---|---|---|
| Mac | `/Users/<名前>/Claude` | `/Users/<名前>/Claude/my-ai` |
| Windows | `C:\Users\<名前>\Claude` | `C:\Users\<名前>\Claude\my-ai` |

いま開いているフォルダ（作業フォルダ）を確かめる。

- 親フォルダ `Claude` を開いているなら、そのまま手順1へ。
- ホームフォルダ（`/Users/<名前>` や `C:\Users\<名前>`）を開いているなら、その中に `Claude` を作り、以降はその中で作業する。相手には「作業用に Claude というフォルダを作りました」と1行で伝える。
- それ以外の場所（デスクトップ、ダウンロードなど）なら、ホームフォルダの下に `Claude` を作り、そこで作業する。最後の手順7で開き直してもらうので、ここでは止まらない。
- 既に `Claude/my-ai` があるなら、セットアップ済みかもしれない。手順7の「開き直し」だけ案内して終える。

## 1. 確かめる

OS を確かめ、次を見る。結果は1行で伝える（「Git は入っています。あと2つ入れます」）。

- Mac：`git --version`、`gh --version`、`python3 --version`
- Windows：`git --version`、`gh --version`、`python --version`、`python3 --version`、`winget --version`

Mac で `git` が無い、または「デベロッパツールをインストールしますか」が出たら：`xcode-select --install` を実行し、相手に、出てきた画面で **インストール** を押してもらう（10〜20分。終わったら知らせてもらう）。これで `git` と `python3` が両方入る。

Windows で `git` が無ければ、相手に https://git-scm.com/downloads/win からインストーラを実行してもらう（設定はすべてそのまま Next）。終わったら、アプリを完全に終了して開き直し、もう一度この URL を貼ってもらう。

## 2. Python を入れる（Windows のみ）

フックとメニューが `python3` という名前で Python を呼ぶ。Windows には、Microsoft Store を開くだけの偽の `python3` が最初から入っていて、何も返さないか `exit 49` で黙って失敗する。本物を前に置く。

1. `winget install --id Python.Python.3.12 -e --scope user --accept-package-agreements --accept-source-agreements`
   （winget が無ければ、相手に https://www.python.org/downloads/windows/ のインストーラを実行してもらう。「Add python.exe to PATH」に印を付けてもらう）
2. 入った場所（多くは `%LOCALAPPDATA%\Programs\Python\Python312`）と、その中の `Scripts` を、**ユーザーの** PATH の**先頭**に足す。PowerShell の `[Environment]::SetEnvironmentVariable('Path', <新しい値>, 'User')` で（管理者権限は要らない）。
3. 同じフォルダで `python.exe` を `python3.exe` という名前でコピーする。
4. `setx PYTHONUTF8 1`（日本語の文字化けを防ぐ。テンプレートの設定にも入っているが、念のため）。
5. フルパスの `python3.exe --version` が数字を返すことを確かめる。

## 3. gh（GitHub の道具）を入れる

- Windows：`winget install --id GitHub.cli -e --scope user --accept-package-agreements --accept-source-agreements`。入らなければ https://github.com/cli/cli/releases/latest から `windows_amd64.zip` を取り、`%LOCALAPPDATA%\Programs\gh` に展開して、その `bin` をユーザーの PATH に足す。
- Mac：Homebrew は管理者のパスワードが要るので使わない。https://api.github.com/repos/cli/cli/releases/latest から `macOS_universal.zip` の URL を取り、`~/.local/gh` に展開して、`~/.local/bin/gh` にリンクを作る。`~/.zshrc` に `export PATH="$HOME/.local/bin:$PATH"` が無ければ足す。

## 4. GitHub にログインする

1. `gh auth login --web -h github.com -p https` を**裏で**走らせ（終わりを待たない）、出力に出る **8文字のコード**（`XXXX-XXXX`）を相手に見せる。
2. 相手に https://github.com/login/device を開いてもらい、コードを入れて **Authorize** を押してもらう。
3. `gh auth status` でログインできたか確かめ、`gh auth setup-git` を実行する。

**回り道**（入力待ちで止まる、コードが出ない）：このコマンドは相手の手で動かす必要がある。

- Claude Code（ターミナル）や、`!` が使える入力欄なら：相手に入力欄で `! gh auth login` と打ってもらう（`!` で始めると、その行は Claude ではなくパソコンが直接実行する。手で答える質問があるコマンド用）。
- それ以外：相手にターミナル（Mac）か PowerShell（Windows）を1回だけ開いてもらい、`gh auth login` を貼ってもらう。

質問への答えは「GitHub.com」「HTTPS」「Y」「Login with a web browser」。終わったら戻ってきてもらい、`gh auth status` で確かめる。

## 5. ひな形から、あなたのAIを作る

親フォルダ `Claude` の中で：

```
gh repo create my-ai --private --template a81359441/luna-os --clone
```

- `--private` は外さない。中身はその人の生活の記録になる。
- `my-ai` が既に GitHub にあると言われたら、相手に別の名前を聞かず `my-ai-2` などで作り直してよい。ただしフォルダの名前は手順0の場所と食い違うので、相手に1行で伝える。
- Windows では、改行が Windows 式になっていないか確かめる：`my-ai/bin/init` に `\r` が1つも無いこと（`.gitattributes` で LF になるはず）。あれば `git -C my-ai config core.autocrlf false` のあと、my-ai の中で取り出し直す。

## 6. 動くか確かめる

- `python3 --version` が数字を返す（Windows は Git Bash から：`bash -c "..."`、PATH にフルパスを足して）
- `python3 my-ai/bin/menu --no-color` がエラーなく日本語のメニューを出す（文字化けしない）

## 7. 開き直してもらう

相手に、この順で伝える（ここは文章をそのまま見せてよい）：

1. Claude のアプリを**完全に**終了する（Mac はメニューの「Claude を終了」、Windows は画面右下のタスクトレイの Claude も「終了」）。新しい設定を読み込ませるため
2. アプリを開き、**Code** タブで **Local** と、**`Claude` の中の `my-ai`** フォルダを選ぶ
3. 入力欄に `setup` と打って送る

そして、これからずっと使う約束を1つだけ伝える：**「次からも毎回、Code タブで `my-ai` フォルダを選んでから話しかけてください。別のフォルダだと、わたしは何も覚えていない状態で出てきます。」**

この先は `my-ai` の中の `setup` スキルが引き継ぐ。

## 8. 最後に、止まった所の一覧

このセッションで止まった所、回り道した所を短い一覧にして相手に見せる（職場の情報や個人の情報は入れない）。「紹介してくれた人に送ってください」と添える。次の人のために、この手順を直す材料になる。

## 知っておくこと

- **サンドボックスは使わない。** テンプレートは既定でオフ（Windows ではそもそも使えない）。守りは「何をするか読んでから Allow」と、`.claude/settings.json` の拒否リスト。
- **Luna Home**（ブラウザで見るホーム画面）は Mac 専用で、まだ公開していない。今日は入れない。
- **ターミナルから来た人**（`claude` コマンド）にも、この手順はそのまま使える。違いは手順4の回り道が `!` で済むことだけ。
