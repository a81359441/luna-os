# はじめての方へ（Windows）

ターミナルは使いません。手でやるのは最初の3つだけで、あとは Claude が一つずつ進めてくれます。

- かかる時間：**30分〜1時間**（まだ実機で通した回数が少ないので、目安です）
- 途中で止まったら、画面のスクリーンショットを紹介してくれた人に送ってください。

## 用意するもの

| もの | 説明 |
|---|---|
| Windows 10（1809 以降）か 11 | 会社のパソコンなら、アプリを入れてよいか先に確かめてください |
| Claude の有料プラン | 「Pro」以上。https://claude.ai で申し込めます |
| GitHub のアカウント（無料） | あなたのAIの中身を預ける金庫です。https://github.com/signup で作れます |

## 手でやること（3つ）

**1. Git for Windows を入れる**

https://git-scm.com/downloads/win を開き、ダウンロードしたファイルを実行します。途中の設定はすべてそのまま「Next」で大丈夫です。

**2. Claude のデスクトップアプリを入れる**

https://claude.ai/download から Windows 版を入れて、いつものアカウントでログインします。

**3. 「Code」タブで、作業用のフォルダを開く**

アプリの上の **Code** タブを押し、フォルダを選ぶ画面を出します。

1. 画面の上のアドレス欄に `%USERPROFILE%` と打って Enter
2. 「新しいフォルダー」で **`Claude`** というフォルダを作る
3. その `Claude` フォルダを選ぶ

## あとは、この1行を貼るだけ

Code タブの入力欄に、下の文をそのまま貼って送ってください。

```
https://raw.githubusercontent.com/a81359441/luna-os/main/WINDOWS.md を読んで、「Claude が読む手順」のとおりに、このパソコンでセットアップを進めてください。
```

Claude が「実行してよいか」を聞いてきたら、何をするかの説明を読んでから **Allow** を押してください。

---

## Claude が読む手順

ここから下は、セットアップを進める Claude 向けの手順です。**新しい版が https://luna-os.surge.sh/setup.md にあります。読めるならそちらを優先し、読めなければ下に従う。**

### 進め方

- 相手はターミナルを使ったことがない人。日本語で、短く、一度に一つ。専門用語は使わない（「リポジトリ」ではなく「あなたのAIのフォルダ」）。
- コマンドはあなたが実行する。実行の前に、何をするかを一言で言う。
- **管理者権限（パスワードや「このアプリがデバイスに変更を加えることを許可しますか？」）が要る操作は避ける。** 入れるものはすべてユーザー単位で入れる。どうしても要るときは止まって相手に聞く。
- 選んでもらう場面は、ボタン（AskUserQuestion）で聞く。
- 新しく入れた道具は、このセッションでは PATH にまだ入っていない。フルパスで呼ぶか、そのコマンドの中で PATH を足して呼ぶ。アプリの再起動は最後に1回だけ（手順7）。
- 止まった所、自分で回り道した所は、手順8のために覚えておく。

### 1. 確かめる

`git --version`、`gh --version`、`python --version`、`python3 --version`、`winget --version` を見る。結果を相手に1行で伝える（「Git は入っています。あと2つ入れます」）。Git が無ければ、上の「手でやること 1」に戻ってもらう。

### 2. Python を入れる

フックとメニューが `python3` という名前で Python を呼ぶので、その名前で動くようにする。

1. `winget install --id Python.Python.3.12 -e --scope user --accept-package-agreements --accept-source-agreements`
   （winget が無ければ https://www.python.org/downloads/windows/ のインストーラを相手に実行してもらう。「Add python.exe to PATH」に印を付けてもらう）
2. 入った場所（多くは `%LOCALAPPDATA%\Programs\Python\Python312`）と、その中の `Scripts` を、**ユーザーの** PATH の先頭に足す。PowerShell の `[Environment]::SetEnvironmentVariable('Path', <新しい値>, 'User')` で（管理者権限は要らない）。先頭に置くのは、Microsoft Store を開くだけの偽の `python3` より先に見つかるようにするため。
3. 同じフォルダで `python.exe` を `python3.exe` という名前でコピーする。
4. `setx PYTHONUTF8 1`（日本語を文字化けさせないため）。

### 3. gh（GitHub の道具）を入れる

1. `winget install --id GitHub.cli -e --scope user --accept-package-agreements --accept-source-agreements`
2. 入らなければ、https://github.com/cli/cli/releases/latest から `windows_amd64.zip` を取り、`%LOCALAPPDATA%\Programs\gh` に展開して、その `bin` をユーザーの PATH に足す。

### 4. GitHub にログインする（未検証）

1. `gh auth login --web -h github.com -p https` を、待たずに済むよう裏で走らせ、出力に出る **8文字のコード**（`XXXX-XXXX`）を相手に見せる。
2. 相手に https://github.com/login/device を開いてもらい、コードを入れて **Authorize** を押してもらう。
3. `gh auth status` でログインできたか確かめ、`gh auth setup-git` を実行する。

うまく行かなければ（入力待ちで止まる、コードが出ない）、回り道として、相手に PowerShell を1回だけ開いてもらい、`gh auth login` を貼ってもらう。質問への答えは「GitHub.com」「HTTPS」「Y」「Login with a web browser」。

### 5. ひな形から、あなたのAIを作る

先に、AIの名前を聞く。フォルダの名前（`<フォルダ名>`）は、それを英小文字のローマ字にしたもの（ルナ→`luna`）。聞き方と、名前が重なったときの決め方は https://luna-os.surge.sh/setup.md の手順5と同じ。

いま開いている `Claude` フォルダの中で：

```
gh repo create <フォルダ名> --private --template a81359441/luna-os --clone
git -C <フォルダ名> config luna.aiName "<AIの名前。相手が書いた表記のまま>"
```

できたら、改行が Windows 式になっていないか確かめる：`<フォルダ名>/bin/init` に `\r` が1つも無いこと（`.gitattributes` で LF になるはず）。あれば `git -C <フォルダ名> config core.autocrlf false` のあと、そのフォルダの中で取り出し直す。

### 6. 動くか確かめる

Git Bash で（`bash -c "..."`、PATH にフルパスを足して）：

- `python3 --version` が数字を返す
- `python3 <フォルダ名>/bin/menu --no-color` がエラーなく日本語のメニューを出す（文字化けしない）

### 7. 開き直してもらう

相手に、この順で伝える：

1. Claude のアプリを**完全に**終了する（画面右下のタスクトレイの Claude も「終了」）。新しい PATH を読み込ませるため
2. アプリを開き、Code タブで **`Claude` の中の `<フォルダ名>`** フォルダを選ぶ
3. 入力欄に `setup` と打って送る

この先は `<フォルダ名>` の中の `setup` スキルが引き継ぐ。

### 8. 最後に、止まった所の一覧

このセッションで止まった所、回り道した所を、短い一覧にして相手に見せる（職場の情報や個人の情報は入れない）。紹介してくれた人に送ってもらう。次の人のために、この手順を直す材料になる。

## Windows で知っておくこと（Mac との違い）

- **サンドボックスは使えません**（Claude Code の公式の仕様）。そのぶん「何をするか読んでから Allow」が守りになります。
- **鍵ファイルの `chmod 600` は効きません。** `.gitignore` に入っているので、GitHub には上がりません。
- **呼び出しコマンド**（AIの名前を打てば開く）は、Git Bash の中でだけ使えます。ふだんはデスクトップアプリの Code タブであなたのAIのフォルダを開けば十分です。
- **「別のウィンドウが動いています」の警告**は、Windows では出ません（プロセスを確かめる方法が Mac と違うため、誤って鳴らないよう止めています）。
- **Luna Home**（`docs/luna-home.md`）は Mac 専用です。
