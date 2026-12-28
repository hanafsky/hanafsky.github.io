+++
title="かたはめ"
description="木のピースで枠を埋めるパズル"
titleimage="/assets/project/katahame/title.webp"
published="28 December 2026"
kind="game"
dl="https://github.com/hanafsky/katahame-web/releases/download/v0.6"
+++
# 枠をぴったり埋めるパズル かたはめ
@@date
28 Dec 2026
@@

木のピースで、枠をすき間なく埋めるパズルです。
平らに並べる「平面」と、2段に積む「立体」があります。
難易度は3段階で、1回に5問。時間切れになっても、続けて解けます。

\playgame{/katahame-web/index.html}{かたはめ}{/assets/project/katahame/title.webp}

Web版は体験版で、「やさしい」だけを遊べます。
「ふつう」と「むずかしい」は、[Mac版とWindows版](#ダウンロード)で遊べます。

パソコンのブラウザ向けです。押すと約16MBを読み込みます。
最初は音が出ません。ゲームの右上の「音を出す」を押すと、曲と効果音が鳴ります。

## 遊び方
はじめての方は、タイトルの「チュートリアル」からどうぞ。

| 操作 | マウス | キー |
|:---|:---|:---|
| 置く | ピースをドラッグ | |
| 90度回す | ピースをクリック | R |
| 裏返す（平面）、奥へ倒す（立体） | ピースを右クリック | F |
| 見回す（立体） | 背景をドラッグ | |
| 音量 | 右上の「音量」（Web版は、音を出している間だけ） | Esc |

### 平面
\luminous{/assets/project/katahame/flat.webp}

### 立体
\luminous{/assets/project/katahame/solid.webp}

## ダウンロード
Mac版とWindows版では、3つの難易度をすべて遊べます。

~~~
<div class="game-dl">
<a href="{{fill dl}}/Katahame-0.6-macos.zip"><b>Mac版</b><span>0.6 / zip 64MB / Apple Silicon・Intel</span></a>
<a href="{{fill dl}}/Katahame-0.6-windows.zip"><b>Windows版</b><span>0.6 / zip 43MB / 64ビット</span></a>
</div>
~~~

個人で作ったソフトなので、はじめて開くときに警告が出ます。

- **Mac**: Appleの公証を受けていないため、そのままでは開けません。一度開こうとした後、「システム設定」の「プライバシーとセキュリティ」で「このまま開く」を選びます。
- **Windows**: 「WindowsによってPCが保護されました」と出たら、「詳細情報」から「実行」を選びます。

## ライセンス表示
Godot Engine（MIT）、M PLUS Rounded 1c（SIL OFL 1.1）、FluidR3 GM（MIT）を使用しています。
[ライセンス全文](/katahame-web/LICENSES.txt)

[Projectsの一覧へ戻る](/project/)

\backtotop
