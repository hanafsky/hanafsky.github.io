#!/usr/bin/env bash
# 記事のコードブロックで想定外のエラーが出ていたら失敗させる。
# Franklinはコードが失敗してもビルドを成功扱いにするため、公開前にここで止める。
# 使い方: check_code_errors.sh [サイトのフォルダ]
set -euo pipefail
site="${1:-__site}"

# 公開してよいエラー（"ファイル|含まれるはずの文字列"）
allowed=(
  'assets/tips/franklin/code/output/out.out|`a` not defined'
  'assets/tips/preprocess/category/code/output/_ceval_4.out|CategoricalArray only supports'
  'assets/tips/preprocess/join/code/output/ex4-preprocess3.out|`lag` not defined'
)

if [ ! -d "$site/assets" ]; then
  echo "::error::$site/assets がありません"
  exit 1
fi

unexpected=0
while IFS= read -r file; do
  rel="${file#"$site"/}"
  known=false
  for entry in "${allowed[@]}"; do
    if [ "$rel" = "${entry%%|*}" ] && grep -qF -- "${entry#*|}" "$file"; then
      known=true
    fi
  done
  if $known; then
    echo "想定内のエラー: $rel"
  else
    unexpected=$((unexpected + 1))
    echo "::error::想定外のエラー: $rel"
    head -c 600 "$file"
    echo
  fi
done < <(find "$site/assets" -name '*.out' -exec grep -lE 'Error|Exception' {} + | sort)

if [ "$unexpected" -gt 0 ]; then
  echo "想定外のエラーが${unexpected}件あるため、公開を中止します。"
  echo "外部サイトの一時的な拒否が原因なら、時間をおいて再実行してください。"
  exit 1
fi
echo "想定外のエラーはありません。"
