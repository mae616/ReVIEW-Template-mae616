#!/bin/bash

set -eux

# 日本語フォント（原ノ味フォント）をPDFに埋め込むためのフォントマップ設定
# vvakame/review Dockerイメージにプリインストールされている原ノ味フォントを使用
kanji-config-updmap-sys --jis2004 haranoaji || kanji-config-updmap-sys haranoaji || echo "WARN: kanji-config-updmap-sys failed, font embedding may not work"

bundle install
rm -rf node_modules
# --unsafe-perm はrootでの実行時(= docker環境)で必要 非root時の挙動に影響なし
npm install --unsafe-perm
