# Luna Home（入れたい人だけ）

Luna Home は、ターミナルの横にブラウザで開くローカルの画面です。ブリーフ（今日やること、予定、続きから）をカードで見られ、画面から送ったメッセージに AI がボード（カードの並び）で答えます。入れなくても OS はそのまま動きます。

## 何が要るか

- 本体は別のリポジトリ `a81359441/luna-home-app`（Phoenix、非公開）。使うには招待が要ります。
- この OS の `bin/menu --json`。Home はこれを読んでブリーフを出します（入っています）。
- Mac に Homebrew の Elixir と Node、ログイン済みの `claude`。

## 入れ方

`luna-home-app/bridge/README.md` が手順の正本です。流れだけ書くと：

1. `luna-home-app` を `~/luna-home-app` に clone し、`bridge/channel` で `npm install`。
2. `bridge/hooks/` の board-before-reply をこのリポジトリの `.claude/hooks/` に置き、`.claude/settings.json` に足す。
3. `.gitignore` に `.luna/boards/` `.luna/channels/` `.luna/channel.json` `.luna/turn-origin-*` `.luna/board-guard-*` `.luna/home-ex-token` `.luna/home.*` を足す。
4. Home の柱（大きいカード3つ）を `.luna/home-ex.json` に書く：`{"pillars": [{"title": "仕事", "domains": ["<ドメイン名>"]}]}`
5. サーバーは `LUNA_ROOT=<このリポジトリ> LUNA_AI_NAME=<AI の名前> mix phx.server`（`luna-home-app` の中で）。AI は `luna-home-app/bridge/bin/launch <このリポジトリ>` で立ち上げると、画面とつながります。
6. CLAUDE.md に「答えはボードに書く」決まりを足す（`bridge/README.md` の最後の節）。
