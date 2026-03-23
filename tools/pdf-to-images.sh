#!/bin/bash
# PDFの指定ページを画像（PNG）として保存するツール
# 前提: poppler がインストールされていること（brew install poppler）
#
# 使い方:
#   ./tools/pdf-to-images.sh <PDFファイル> <ページ指定> [出力ディレクトリ] [DPI]
#
# ページ指定の例:
#   1,3,5        → 1, 3, 5ページを出力
#   1-5          → 1〜5ページを出力
#   1,3-5,10     → 1, 3〜5, 10ページを出力
#   all          → 全ページを出力
#
# 例:
#   ./tools/pdf-to-images.sh articles/book.pdf 1,3,5
#   ./tools/pdf-to-images.sh articles/book.pdf 1-10 output/samples
#   ./tools/pdf-to-images.sh articles/book.pdf all output/samples 300

set -euo pipefail

# 引数チェック
if [ $# -lt 2 ]; then
  echo "使い方: $0 <PDFファイル> <ページ指定> [出力ディレクトリ] [DPI]"
  echo ""
  echo "ページ指定:"
  echo "  1,3,5      → 1, 3, 5ページ"
  echo "  1-5        → 1〜5ページ"
  echo "  1,3-5,10   → 1, 3〜5, 10ページ"
  echo "  all        → 全ページ"
  echo ""
  echo "例:"
  echo "  $0 articles/book.pdf 1,3,5"
  echo "  $0 articles/book.pdf 1-10 output/samples 300"
  exit 1
fi

PDF_FILE="$1"
PAGE_SPEC="$2"
OUTPUT_DIR="${3:-output/sample-pages}"
DPI="${4:-200}"

# PDFファイルの存在チェック
if [ ! -f "$PDF_FILE" ]; then
  echo "エラー: PDFファイルが見つかりません: $PDF_FILE"
  exit 1
fi

# pdftoppmの存在チェック
if ! command -v pdftoppm &> /dev/null; then
  echo "エラー: pdftoppm が見つかりません。poppler をインストールしてください:"
  echo "  brew install poppler"
  exit 1
fi

# 出力ディレクトリの作成
mkdir -p "$OUTPUT_DIR"

# PDFのファイル名（拡張子なし）を取得
PDF_BASENAME=$(basename "$PDF_FILE" .pdf)

# PDFの総ページ数を取得
TOTAL_PAGES=$(pdfinfo "$PDF_FILE" | grep "Pages:" | awk '{print $2}')
echo "PDF: $PDF_FILE （全${TOTAL_PAGES}ページ）"
echo "DPI: $DPI"
echo "出力先: $OUTPUT_DIR"
echo ""

# ページ指定をパースしてページ番号の配列を作る
parse_pages() {
  local spec="$1"
  local pages=()

  if [ "$spec" = "all" ]; then
    for ((i=1; i<=TOTAL_PAGES; i++)); do
      pages+=("$i")
    done
  else
    # カンマ区切りで分割
    IFS=',' read -ra parts <<< "$spec"
    for part in "${parts[@]}"; do
      if [[ "$part" == *-* ]]; then
        # 範囲指定（例: 1-5）
        local start end
        start=$(echo "$part" | cut -d'-' -f1)
        end=$(echo "$part" | cut -d'-' -f2)
        for ((i=start; i<=end; i++)); do
          pages+=("$i")
        done
      else
        # 単一ページ
        pages+=("$part")
      fi
    done
  fi

  echo "${pages[@]}"
}

PAGES=($(parse_pages "$PAGE_SPEC"))
echo "対象ページ: ${PAGES[*]}"
echo ""

# 各ページを画像化
COUNT=0
for PAGE in "${PAGES[@]}"; do
  if [ "$PAGE" -lt 1 ] || [ "$PAGE" -gt "$TOTAL_PAGES" ]; then
    echo "警告: ページ${PAGE}はスキップ（範囲外: 1〜${TOTAL_PAGES}）"
    continue
  fi

  OUTPUT_FILE="${OUTPUT_DIR}/${PDF_BASENAME}_p$(printf '%03d' "$PAGE")"
  echo "ページ ${PAGE} → ${OUTPUT_FILE}.png"
  pdftoppm -png -r "$DPI" -f "$PAGE" -l "$PAGE" -singlefile "$PDF_FILE" "$OUTPUT_FILE"
  COUNT=$((COUNT + 1))
done

echo ""
echo "完了: ${COUNT}ページの画像を ${OUTPUT_DIR}/ に保存しました"
