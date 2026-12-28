+++
title="格子ボルツマン法"
description="流体計算のLatticeBoltzmann.jl"
titleimage="/assets/tips/lbm/baffled_stream.jpg"
published="27 December 2026"
kind="app"
hascode=true
+++
# 格子ボルツマン法ソルバー LatticeBoltzmann.jl
@@date
27 Dec 2026
@@

\luminous{/assets/tips/lbm/baffled_stream.jpg}
\lineskip

格子ボルツマン法（LBM）で流体を計算する、juliaのパッケージです。
AIに作らせた3次元の形を読み込んで、短いコードで流れを計算できます。
同じコードが、2次元と3次元、CPUとGPUで動きます。

- [紹介記事: AIに形を作らせて、juliaで流れを計算する](/tips/lbm/)
- [GitHubリポジトリ](https://github.com/hanafsky/LatticeBoltzmann.jl)
- [日本語のREADME](https://github.com/hanafsky/LatticeBoltzmann.jl/blob/main/README.ja.md)
- [ドキュメント（英語）](https://hanafsky.com/LatticeBoltzmann.jl/stable/)

## 主な機能
- **流れの計算**: 壁、流入と流出、曲がった形状、物体にかかる力を扱えます。
- **熱と物質の輸送**: 温度や濃度の移流拡散、自然対流などを計算できます。
- **形状の読み込み**: STLファイルや、CADで作った形状を使えます。
- **最適化**: 随伴法で勾配を求め、トポロジー最適化ができます。
- **並列計算**: Apple SiliconとNVIDIAのGPU、MPIに対応しています。

## インストール
julia 1.10以降で、パッケージモードから追加できます。

```julia
] add LatticeBoltzmann
```

[Projectsの一覧へ戻る](/project/)

\backtotop
