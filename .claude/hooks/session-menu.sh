#!/usr/bin/env bash
# SessionStart(startup): スタートメニュー（ブリーフ）を出す。
# bin/menu が決定的に描くので、モデルはこれを作るのにトークンを1つも使わない。
# セッション開始を失敗させないこと。何があっても exit 0。
set -u
ROOT="${CLAUDE_PROJECT_DIR:-${GROK_WORKSPACE_ROOT:-$PWD}}"
[ -x "$ROOT/bin/menu" ] || exit 0
# Python が動かないと、メニューも守りのフックも黙って止まる（Windows の Store の偽物など）。黙らせない。
if ! python3 -c "" >/dev/null 2>&1; then
  echo "⚠ Python が動いていないため、メニューと一部の安全確認が止まっています。最初の返事で相手に伝えること：「アプリを完全に終了して、開き直してください」。直らなければ https://luna-os.surge.sh/setup.md の手順2。"
  exit 0
fi
python3 "$ROOT/bin/menu" --no-color 2>/dev/null \
  || echo "⚠ メニューを出せませんでした。相手に一言伝え、bin/menu --no-color を実行して原因を確かめること。"
exit 0
