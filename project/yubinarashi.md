+++
title="ゆびならし"
description="分割キーボードに慣れるタイピング練習"
titleimage="/assets/project/yubinarashi/title.webp"
published="2 January 2027"
kind="game"
dl="https://github.com/hanafsky/yubinarashi-web/releases/download/v0.4"
+++
# 分割キーボードに慣れるタイピング練習 ゆびならし
@@date
2 Jan 2027
@@

左右に分かれ、キーが列ごとに上下にずれたキーボードに、指をならすためのタイピング練習です。
自分の「Orca echo」に慣れたくて作りました。
1回10問で、時間制限はありません。まちがえると、正しいキーが絵の中で光ります。

\playgame{/yubinarashi-web/index.html}{ゆびならし}{/assets/project/yubinarashi/title.webp}

パソコンのブラウザ向けで、スマートフォンでは遊べません。押すと約12MBを読み込みます。
最初は音が出ません。ゲームの右上の「音：なし」を押すと、効果音が鳴ります。

## 遊ぶ前に
- **日本語入力を切る**: 英数のまま、ローマ字で打ちます。
- **英語配列にする**: パソコンのキーボード設定が日本語配列だと、多くの記号が別の文字になり、「記号」や「パスとコード」が途中で止まります。
- **絵は作者のキー設定**: fnキーで出す数字や記号の場所は、作者が自分用に決めたものです。ほかの英語配列のキーボードでも同じ文字を打てば進みますが、光る場所は合いません。
- **拡張機能を切る**: Vimiumなどの拡張機能を使っている場合は、このサイトで切ってください。

キーが反応しないときは、ゲームの画面を一度クリックします。

## 練習できること
| コース | 内容 |
|:---|:---|
| 文字 | 単語と短い文を、ローマ字で打つ |
| 数字 | 数字の並びと、計算式 |
| 記号 | 記号だけの並びと、コード風の1行 |
| 矢印 | 矢印キーを、右手か左手で打つ |
| 指の列 | 同じ指を縦に動かす練習と、中央や隣の列へ伸ばす練習 |
| パスとコード | ファイルのパスと、Python、Julia、TypeScript、Rust、シェルの1行 |

まちがえた文字は覚えておき、次の回から多めに出します。
この記録は、遊んだブラウザやパソコンの中だけに残り、タイトルの「忘れる」で消せます。

### 数字
\luminous{/assets/project/yubinarashi/number.webp}

### パスとコード
\luminous{/assets/project/yubinarashi/path.webp}

## ダウンロード
Mac版とWindows版でも、同じ6つのコースを遊べます。

~~~
<div class="game-dl">
<a href="{{fill dl}}/Yubinarashi-0.4-macos-arm64.zip"><b>Mac版</b><span>0.4 / zip 30MB / Apple Silicon、macOS 13以降</span></a>
<a href="{{fill dl}}/Yubinarashi-0.4-windows.zip"><b>Windows版</b><span>0.4 / zip 39MB / 64ビット</span></a>
</div>
~~~

個人で作ったソフトなので、はじめて開くときに警告が出ます。

- **Mac**: Appleの公証を受けていないため、そのままでは開けません。一度開こうとした後、「システム設定」の「プライバシーとセキュリティ」で「このまま開く」を選びます。
- **Windows**: 「WindowsによってPCが保護されました」と出たら、「詳細情報」から「実行」を選びます。

## ライセンス表示
Godot Engine（MIT）、M PLUS Rounded 1c（SIL OFL 1.1）を使用しています。
[ライセンス全文](/yubinarashi-web/LICENSES.txt)

「Orca echo」はKeychronの製品です。このソフトは個人の作品で、Keychronとは関係ありません。

[Projectsの一覧へ戻る](/project/)

\backtotop
