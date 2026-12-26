# はじめての方へ（Windows）

**https://luna-os.surge.sh を開いて、そのとおりに進めてください。** ターミナルは使いません。Claude のデスクトップアプリで進めます。

Windows では、先に Git を入れておきます。https://git-scm.com/downloads/win からダウンロードして実行し、設定は変えずに「Next」を押してください。

**このファイルを読んでいる Claude へ：** 手順は https://luna-os.surge.sh/setup.md にあります。それを読んで、そのとおりに進めてください。

## Windows で知っておくこと（Mac との違い）

- **サンドボックスは使えません**（Claude Code の公式の仕様）。そのぶん「何をするか読んでから Allow」が守りになります。
- **鍵ファイルの `chmod 600` は効きません。** `.gitignore` に入っているので、GitHub には上がりません。
- **呼び出しコマンド**（AIの名前を打てば開く）は、Git Bash の中でだけ使えます。ふだんはデスクトップアプリの Code タブであなたのAIのフォルダを開けば十分です。
- **「別のウィンドウが動いています」の警告**は、Windows では出ません（プロセスを確かめる方法が Mac と違うため、誤って鳴らないよう止めています）。
- **Luna Home**（`docs/luna-home.md`）は Mac 専用です。
