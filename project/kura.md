+++
title="蔵 Kura"
description="ターミナルで動く2画面ファイラー"
titleimage="/assets/project/kura-preview.gif"
published="27 December 2026"
kind="app"
hascode=true
+++
# 2画面ファイラー 蔵 Kura
@@date
27 Dec 2026
@@

\luminous{/assets/project/kura-preview.gif}
\lineskip

ターミナルで動く、Rust製の2画面ファイラーです。
Vimライクなキーで操作でき、コーディングエージェントの隣で使うことを考えて作っています。

- [紹介サイト](https://hanafsky.com/Kura/)
- [ドキュメント（日本語）](https://hanafsky.com/Kura/ja/docs/)
- [GitHubリポジトリ](https://github.com/hanafsky/Kura)
- [ゲームでキーを覚える kura adventure](https://hanafsky.com/Kura/ja/adventure/)

## 作ったきっかけ
以前から2画面ファイラーを愛用しており、windows PCではいくつかあるものの
Macではあまり見かけないと思い、作って見た次第です。

最初は、codex-cliが登場したときにデモで作ってみたアプリで、
一回もコードを見ずにバイブコーディングしたものでした。
そこから機能を足していき、バージョン2.0.0まで育ちました。

## 主な機能
- **2画面での操作**: 反対のペインへ1キーでコピー・移動でき、取り消しもできます。ローマ字で日本語のファイル名も探せます。
- **プレビュー**: ソースコード、Markdown、画像、動画、PDF、Office文書を表示できます。
- **git**: 変更のあるファイルだけの表示、差分、worktreeに対応しています。
- **ssh**: 接続先のフォルダをペインで開けます。
- **コーディングエージェントとの連携**: ファイルの参照をエージェントに渡したり、エージェントが変更したファイルを確認したりできます。

## インストール
macOSとLinuxでは、Homebrewでインストールできます。

```bash
brew install hanafsky/tap/kura
```

WindowsではWSL2の中で動きます。
そのほかの入れ方は[インストールのページ](https://hanafsky.com/Kura/ja/docs/install/)をご覧ください。

[Projectsの一覧へ戻る](/project/)

\backtotop
