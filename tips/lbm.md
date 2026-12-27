+++
title="格子ボルツマン法"
description="AIと短いコードで流体計算"
titleimage="/assets/tips/lbm/baffled_stream.jpg"
rss_description="![titleimage](/assets/tips/lbm/baffled_stream.jpg)AIに作らせた3次元モデルの流れを、LatticeBoltzmann.jlの短いコードで計算します。"
rss_pubdate=Date(2026, 12, 27)
published="27 December 2026"
rss_category="julia"
hascode=true
hasmath=true
tags=["thirdparty"]
isjulia=true
+++
# AIに形を作らせて、juliaで流れを計算する - 格子ボルツマン法
@@date
27 Dec 2026
@@

\titleimage{/assets/tips/lbm/baffled_stream.jpg}{LatticeBoltzmann.jlで計算した、じゃま板付きの管の流線}
\share{tips/lbm/}{AIに形を作らせて、juliaで流れを計算する}

上の絵は、4枚のじゃま板が付いた管の中の流れです。
管の形は、日本語で頼んでAIに作らせました。
その形をjuliaで読み込んで流れを計算するコードは、\marker{空行を除いて15行ほど}です。

流体計算では、形を作り、メッシュを切り、境界条件を付けるまでに手間がかかりがちです。
自作のパッケージ[LatticeBoltzmann.jl](https://github.com/hanafsky/LatticeBoltzmann.jl)を使うと、
\marker{形を言葉で頼むところから計算結果の絵まで}を、短いコードで一気に進められます。

この記事では、まず格子ボルツマン法の仕組みを絵で説明し、それからこの管の流れを計算する手順を紹介します。
数式が好きな方のために、付録に離散化の過程もまとめました。

\toc

## 格子ボルツマン法を絵で見る
格子ボルツマン法（Lattice Boltzmann Method, LBM）では、流体を\marker{格子の上を動く粒子の集まり}と考えます。
ただし、粒子が動ける方向は決まっています。2次元でよく使われるのは、次の9通りです。

\luminous{/assets/tips/lbm/d2q9.png}

真ん中の点にいる粒子は、1ステップの間に、その場にとどまる（0）か、縦横（1〜4）か斜め（5〜8）の隣の点へ移ります。
この格子を**D2Q9**と呼びます。D2は2次元、Q9は9方向という意味です。
3次元では、19方向のD3Q19や27方向のD3Q27を使います。

計算は、次の動作の繰り返しです。矢印の長さは、その方向へ動く粒子の多さを表しています。

~~~
<div style="text-align:center"><a href="/assets/tips/lbm/collide_stream.png" class="zoom"><img src="/assets/tips/lbm/collide_stream.png" alt="" style="padding:0;width:100%"></a></div>
~~~

1. 各方向から、格子点に粒子が集まります。
2. 粒子どうしが**衝突**して、方向ごとの偏りがならされます。粒子の総量と、全体の運動量は変わりません。
3. ならされた粒子が、それぞれの方向の隣の点へ移ります。これを**並進**と呼びます。

流体の密度は、集まった粒子の合計から求まります。流速は、矢印の向きまで考えて足し合わせ、密度で割れば求まります。

式で書いても1行です。方向 $i$ へ動く粒子の量を $f_i$、その速度を $\mathbf{c}_i$ とします。

$$f_i(\mathbf{x}+\mathbf{c}_i,\, t+1) = f_i(\mathbf{x},t) - \frac{1}{\tau}\Bigl(f_i(\mathbf{x},t) - f_i^{eq}(\mathbf{x},t)\Bigr)$$

右辺が衝突で、$f_i$ を偏りのない状態 $f_i^{eq}$（平衡分布）に近づけます。左辺が並進です。
$\tau$ は緩和時間で、大きいほど粘っこい流体になります。

この仕組みには、うれしい点が2つあります。

- **形に合わせたメッシュがいりません。** 格子点が流体の中か外かと、壁までの距離が分かれば計算できます。だから、AIが作った形をそのまま渡せます。
- **並列計算に向いています。** 使うのは自分と隣の点の値だけなので、GPUで速く計算できます。

## AIに形を作らせて、流れを計算する

### 準備
LatticeBoltzmann.jlは、juliaのパッケージモードから追加できます。絵を描くのでCairoMakieも入れます。

```julia
] add LatticeBoltzmann CairoMakie
```

このパッケージには、AIエージェント向けの説明書（スキル）が付いています。
Claude Codeで使う場合は、作業フォルダで次を実行すると、エージェントが使い方を参照できるようになります。

```julia
using LatticeBoltzmann
LatticeBoltzmann.install_skills()
```

形を作るのは、pythonのCADライブラリ[build123d](https://github.com/gumyr/build123d)です。
[uv](https://docs.astral.sh/uv/)を入れておくと、必要なライブラリは実行するときに自動で用意されます。

### 日本語で頼む
AIエージェント（Claude Code）には、次のように頼みました。

build123dで、じゃま板付きの管の「流体が流れる部分」を作ってください。
- 管は内径20 mm、長さ100 mmで、x軸方向に置く
- 厚さ3 mmのじゃま板を4枚、x = 20, 40, 60, 80 mm に上下交互に付ける。1枚が管の高さの60%をふさぐ
- x = 0 の面を ``inlet``、x = 100 の面を ``outlet``、じゃま板の表面を ``baffles`` と名付ける
- LatticeBoltzmann.jl の ``lbm_export.py`` で ``baffled_pipe`` フォルダに書き出す

できるだけ短いコードでお願いします。

返ってきたコードの主な部分がこちらです（[全文](/assets/tips/lbm/baffled_pipe.py)）。

```python
from build123d import Box, Cylinder, Pos, Rot
from lbm_export import Region, export_geometry, on_plane

fluid = Pos(50, 0, 0) * Rot(0, 90, 0) * Cylinder(10, 100)  # 内径20 mm、x = 0..100
# 管からはみ出す高さ20 mmの箱を引く。中心をz = ∓8に置くと、管の中には高さ12 mm（60%）だけ入る
for x, z in [(20, -8), (40, 8), (60, -8), (80, 8)]:
    fluid -= Pos(x, 0, z) * Box(3, 30, 20)

geom = export_geometry(
    fluid,
    "baffled_pipe",
    regions={
        "inlet": Region("inlet", where=on_plane(x=0)),
        "outlet": Region("outlet", where=on_plane(x=100)),
        # 両端以外の平面は、すべてじゃま板の表面
        "baffles": Region("wall", where=lambda f: f.is_planar and 1 < f.center().X < 99),
    },
    unit="mm",
    tolerance=0.05,
)
```

円柱から箱を4つ引いて、面に名前を付けて書き出すだけです。
\marker{入口や出口に名前を付けておく}のがポイントで、juliaの側ではこの名前で境界条件を付けます。

実は、AIの最初のコードはエラーで止まりました。入口の面が、じゃま板の面としても選ばれていたためです。
書き出しに使う``lbm_export.py``が面の重複を検査するので、AIは自分で気づいて1行直し、2回目で成功しました。
できた形の体積は、手計算の29054 mm³と一致しています。

``lbm_export.py``はLatticeBoltzmann.jlに入っています。自分で実行するときは、その場所をpythonに教えます。

```bash
export PYTHONPATH=$(julia -e 'using LatticeBoltzmann; print(joinpath(pkgdir(LatticeBoltzmann), "python"))')
uv run baffled_pipe.py
```

できた形です。

\luminous{/assets/tips/lbm/baffled_geom.jpg}

### juliaで計算する
書き出したフォルダを読み込んで、流れを計算します。

```julia
using LatticeBoltzmann, CairoMakie

geom = read_geometry("baffled_pipe")          # AIが作った形
h = 0.5                                       # 格子の間隔 (mm)
grid = Grid(geom; spacing = h)
inlet = region_nodes(geom, grid, "inlet")     # 名前で入口と出口を選ぶ
outlet = region_nodes(geom, grid, "outlet")

U = 0.01                                      # 平均流速（格子単位）
ν = U * (20 / h) / 20                         # レイノルズ数を20にする動粘性係数
sim = Simulation(D3Q19(), size(grid);
                 collision = TRT(ν = ν), shape = geom, grid,
                 velocity_bc = (I...) -> inlet[I...] ? (U, 0, 0) : nothing,
                 density_bc = (I...) -> outlet[I...] ? 1 : nothing)
step!(sim, 20_000)

fieldplot(sim, :speed; coordinates = grid, outline = geom,
          slice = 2 => size(grid, 2) ÷ 2,     # 管の中央の断面
          figure = (; size = (900, 260)), axis = (; aspect = DataAspect()))
```

これで終わりです。メッシュを切る作業はありません。
入口から流速``U``で流し込み、出口の圧力を一定にして、2万ステップ進めています。
水なら、平均流速が毎秒1 mmほどのゆっくりした流れにあたります。

~~~
<div style="text-align:center"><a href="/assets/tips/lbm/baffled_slice.png" class="zoom"><img src="/assets/tips/lbm/baffled_slice.png" alt="" style="padding:0;width:100%"></a></div>
~~~

格子点は約36万個で、Apple M2のCPU（4スレッド）で2分ほどかかりました。
板のすき間で流れが速くなり、板の後ろはよどんでいることが分かります。

GPUで計算するときは、``using Metal``（NVIDIAなら``using CUDA``）を足して、
``Simulation``に``backend = MetalBackend()``（NVIDIAなら``CUDABackend()``）を渡します。ほかのコードは同じです。

### 結果を読む
じゃま板を付けると、圧力損失はどのくらい増えるでしょうか。
断面の平均圧力を x = 5 mm と 95 mm で比べ、板のない管の理論値（ハーゲン・ポアズイユの式）との比を求めました。

| 格子の間隔 | 格子点の数 | 圧力損失（板のない管との比） |
|:---|:---|:---|
| 0.5 mm | 約36万 | 7.6倍 |
| 0.33 mm | 約116万 | 8.0倍 |

圧力損失は、\marker{板のない管の約8倍}です。
格子を細かくすると値がまだ5%ほど変わるので、正確な値がほしいときは、さらに細かい格子で確かめる必要があります。
なお、この形には比べられる文献値がありません。冒頭の絵は、0.33 mmの格子の結果に、流線を追うコードを別に足して描きました。

入口に近い断面と出口に近い断面の流量の差は、0.5 mmの格子で0.1%未満、0.33 mmの格子で約2%でした。
1 mmの粗い格子も試しましたが、流量が15%も違い、使えない結果でした。
絵はそれらしく見えても、\marker{流量のつり合いと、格子を変えたときの変化}は確かめたほうがよいです。

板の枚数や間隔を変えたければ、AIに「板を6枚にして」と頼んで、同じjuliaのコードを実行すれば済みます。

## どこまで信用できるか
答えの分かっている問題でも確かめておきます。

### 平行平板間の流れ
2枚の平行な板の間を、一様な力で押し流す流れ（ポアズイユ流れ）です。

```julia
using LatticeBoltzmann

nx, ny = 4, 19
sim = Simulation(D2Q9(), (nx, ny);
                 collision = TRT(ν = 0.1),
                 force = (1e-5, 0),
                 solid = (i, j) -> j == 1 || j == ny)   # 上下の端を壁にする
step!(sim, 10_000)
u = velocity(sim)
```

最大流速は0.00361245で、解析解の0.00361250との差は約0.001%でした。流速の分布も、放物線と重なります。

\luminous{/assets/tips/lbm/poiseuille.png}

### 円柱の後ろの渦
流路に円柱を置くと、後ろから渦が交互に放出されます。カルマン渦列と呼ばれる現象です。
Schäfer & Turek (1996)のベンチマークの、レイノルズ数100のケースを計算しました。
色は渦度（流れの回転の強さ）です。

\luminous{/assets/tips/lbm/cylinder.gif}

[FEATFLOWの参照データ](https://wwwold.mathematik.tu-dortmund.de/~featflow/en/benchmarks/cfdbenchmarking/flow/dfg_benchmark2_re100.html)と比べると、次のようになりました。

|  | 計算結果 | 参照データ |
|:---|:---|:---|
| 抗力係数の最大値 | 3.280 | 3.2274 |
| 揚力係数の最大値 | 0.941 | 0.9866 |
| 揚力係数の最小値 | -0.972 | -1.0213 |
| ストローハル数 | 0.3015 | 0.3018 |

渦が出る周期を表すストローハル数は、約0.1%の差で一致しました。
抗力係数は約1.6%大きく、揚力係数は約5%小さく出ています。円柱の直径を20格子で表した粗い計算なので、力の値にはこのくらいの差が残ります。
コードはドキュメントの[Cylinder in a channel](https://hanafsky.com/LatticeBoltzmann.jl/dev/tutorials/cylinder_benchmark/)にあります。

## まとめ
- 格子ボルツマン法は、粒子の衝突と並進を繰り返して流れを計算する方法です。形に合わせたメッシュがいりません。
- LatticeBoltzmann.jlを使うと、AIに作らせた3次元の形から、流れの計算と作図まで短いコードで進められます。
- 答えの分かっている問題と比べ、流量のつり合いや格子の細かさも確かめながら使いましょう。

熱流体、トポロジー最適化、MPIによる分割計算などもできます。
くわしくは[ドキュメント](https://hanafsky.com/LatticeBoltzmann.jl/stable/)（英語）と
[日本語のREADME](https://github.com/hanafsky/LatticeBoltzmann.jl/blob/main/README.ja.md)をご覧ください。
この記事の計算には、LatticeBoltzmann.jl v0.6.2とjulia 1.12.5を使いました。

## 付録: 9本の矢印はどこから来るのか
本文の1行の式は、連続的な方程式を\marker{速度、時間、空間の順に離散化}すると出てきます。
9本の矢印も、その途中で自然に現れます。

### 出発点: ボルツマン方程式
位置 $\mathbf{x}$、時刻 $t$ に、速度 $\boldsymbol{\xi}$ で動いている粒子の量を $f(\mathbf{x},\boldsymbol{\xi},t)$ とします。
衝突を「平衡分布へ時間 $\lambda$ で近づく」と単純にした式（BGK近似）が出発点です。外から力はかからないとします。

$$\frac{\partial f}{\partial t} + \boldsymbol{\xi}\cdot\nabla f = -\frac{1}{\lambda}\Bigl(f - f^{eq}\Bigr)$$

平衡分布 $f^{eq}$ は、流速 $\mathbf{u}$ を中心とする正規分布（マクスウェル分布）です。$c_s$ は音速です。
この段階では、速度 $\boldsymbol{\xi}$ も時間も空間も連続です。

### 速度の離散化: 成分に分けて3点ずつ選ぶ
2次元の正規分布は、\marker{x成分とy成分の正規分布の積}に分けられます。

$$f^{eq} = \rho\, g(\xi_x, u_x)\, g(\xi_y, u_y), \qquad g(\xi, u) = \frac{1}{\sqrt{2\pi}\,c_s} \exp\Bigl(-\frac{(\xi-u)^2}{2c_s^2}\Bigr)$$

だから、1成分だけ考えれば十分です。
流速 $u$ が音速より十分小さいとして、$u$ の2次まで展開します。$\omega(\xi) = g(\xi, 0)$ は静止した流体の分布です。

$$g(\xi,u) \approx \omega(\xi)\Bigl(1 + \frac{\xi u}{c_s^2} + \frac{(\xi^2-c_s^2)\,u^2}{2c_s^4}\Bigr)$$

正規分布に多項式が掛かった形になりました。
ほしいのは密度や運動量、つまり、これに $\xi$ の多項式を掛けて積分した値です。
正規分布と多項式の積の積分は、\marker{ガウス・エルミート求積}を使うと、数点の値の重み付きの和で正確に求まります。
3点なら、5次の多項式 $p(\xi)$ まで正確です。

$$\int \omega(\xi)\,p(\xi)\,d\xi = \frac{1}{6}\,p(-\sqrt{3}c_s) + \frac{2}{3}\,p(0) + \frac{1}{6}\,p(\sqrt{3}c_s)$$

流れの方程式に必要な積分は、$f^{eq}$ の2次と、掛ける多項式の3次を合わせて、5次までです。ちょうど3点で足ります。
速度は連続的に無数にあるのに、\marker{3つの速度だけを見れば十分}というわけです。

$\sqrt{3}c_s$ を速さの単位にとると、3つの速度は $-1, 0, 1$ で、$c_s^2 = 1/3$ になります。
x成分とy成分を組み合わせると、3×3で9通りです。これがD2Q9の9本の矢印です。重みも掛け算で決まります。

|  | x: -1（1/6） | x: 0（2/3） | x: 1（1/6） |
|:---|:---|:---|:---|
| **y: 1（1/6）** | 1/36 | 1/9 | 1/36 |
| **y: 0（2/3）** | 1/9 | 4/9 | 1/9 |
| **y: -1（1/6）** | 1/36 | 1/9 | 1/36 |

静止が4/9、縦横が1/9、斜めが1/36です。この重みを $w_i$ とすると、展開した平衡分布は次の形にまとまります。

$$f_i^{eq} = w_i\,\rho\,\Bigl(1 + 3\,\mathbf{c}_i\cdot\mathbf{u} + \frac{9}{2}(\mathbf{c}_i\cdot\mathbf{u})^2 - \frac{3}{2}\mathbf{u}\cdot\mathbf{u}\Bigr)$$

3成分で同じことをすると27方向のD3Q27になります。D3Q19は、そこから方向を減らした格子です。

### 時間の離散化: 粒子と一緒に動く
速度が9つに決まったので、方程式も9本になります。

$$\frac{\partial f_i}{\partial t} + \mathbf{c}_i\cdot\nabla f_i = \Omega_i, \qquad \Omega_i = -\frac{1}{\lambda}\Bigl(f_i - f_i^{eq}\Bigr)$$

左辺は、速度 $\mathbf{c}_i$ で動く粒子と一緒に見たときの、$f_i$ の時間変化です。
そこで、粒子の道筋に沿って $\Delta t$ だけ積分します。右辺の積分は、両端の平均をとる台形公式で近似します。

$$f_i(\mathbf{x}+\mathbf{c}_i\Delta t,\, t+\Delta t) - f_i(\mathbf{x},t) = \frac{\Delta t}{2}\Bigl(\Omega_i(\mathbf{x}+\mathbf{c}_i\Delta t,\, t+\Delta t) + \Omega_i(\mathbf{x},t)\Bigr)$$

右辺に、まだ分からない $t+\Delta t$ の値が入ってしまいました。
ここで、次のように変数を置き換えます。

$$\bar{f}_i = f_i - \frac{\Delta t}{2}\,\Omega_i$$

すると未知の項が消えて、順番に計算できる式になります。

$$\bar{f}_i(\mathbf{x}+\mathbf{c}_i\Delta t,\, t+\Delta t) = \bar{f}_i(\mathbf{x},t) - \frac{1}{\tau}\Bigl(\bar{f}_i(\mathbf{x},t) - f_i^{eq}(\mathbf{x},t)\Bigr)$$

ここで、緩和時間 $\tau$ は次のように決まります。

$$\tau = \frac{\lambda}{\Delta t} + \frac{1}{2}$$

本文の $f_i$ は、実はこの $\bar{f}_i$ です。
衝突で粒子の総量と運動量は変わらないので、密度と流速は $\bar{f}_i$ から同じように求められます。

動粘性係数は $\nu = c_s^2\lambda$ なので、格子単位（$\Delta t = 1$）では次のようになります。

$$\nu = \frac{1}{3}\Bigl(\tau - \frac{1}{2}\Bigr)$$

この1/2は、\marker{台形公式の変数の置き換えから出てきたもの}です。

### 空間の離散化: ちょうど隣の点に着く
最後は空間です。格子の間隔を、速さ1の粒子が $\Delta t$ の間に進む距離と同じにします。
すると、9方向のどの粒子も、\marker{1ステップでちょうど隣の格子点に着きます}。
補間も空間の差分もいらず、並進は値を隣の点へ移すだけになります。

間隔も時間刻みも1とすると、本文の式になります。

$$f_i(\mathbf{x}+\mathbf{c}_i,\, t+1) = f_i(\mathbf{x},t) - \frac{1}{\tau}\Bigl(f_i(\mathbf{x},t) - f_i^{eq}(\mathbf{x},t)\Bigr)$$

流れが遅く、変化がゆるやかなとき、この式の解はナビエ・ストークス方程式の解に近づくことが知られています。
なお、この記事の計算では、BGK近似の代わりに、緩和時間を2つ使うTRTという衝突のモデルを使っています。

\right{めでたしめでたし}
\share{tips/lbm/}{AIに形を作らせて、juliaで流れを計算する}
\backtotop

{{ addcomments }}
