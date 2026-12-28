<!--
Add here global page variables to use throughout your
website.
The website_* must be defined for the RSS to work
-->

@def website_title = "Hanafsky.com"
@def website_descr = "a web site to share information mainly about julia-lang"
@def website_url = "https://hanafsky.github.io/"

@def description=""
@def author = "Kei Hanafusa"


@def mintoclevel = 2
@def maxtoclevel = 3

@def hasmermaid = false
@def isblog = false
@def isjulia = false

<!--
Add here files or directories that should be ignored by Franklin, otherwise
these files might be copied and, if markdown, processed by Franklin which
you might not want. Indicate directories by ending the name with a `/`.
-->

@def ignore = ["node_modules/", "franklin", "franklin.pub","tips/tips_template.md","blog/blog_template.md"]

<!--
Add here global latex commands to use throughout your
pages. It can be math commands but does not need to be.
For instance:
* \newcommand{\phrase}{This is a long phrase to copy.}
-->

\newcommand{\R}{\mathbb R}
\newcommand{\scal}[1]{\langle #1 \rangle}

\newcommand{\lineskip}{@@blank@@}
\newcommand{\skipline}{\lineskip}
\newcommand{\note}[1]{@@note @@title 😲 Note@@ @@content #1 @@ @@}
\newcommand{\success}[1]{@@success @@title 😄 Excellent! @@ @@content #1 @@ @@}
\newcommand{\warning}[1]{@@warning @@title 😕 Warning! @@ @@content #1 @@ @@}
\newcommand{\danger}[1]{@@danger @@title 😱 Danger! @@ @@content #1 @@ @@}
\newcommand{\compat}[1]{@@compat @@title 😐 Compatible @@ @@content #1 @@ @@}
\newcommand{\right}[1]{~~~ <p style="text-align:right"> #1 </p>~~~}
\newcommand{\center}[1]{~~~ <div style="text-align:center"> #1 </div>~~~}
\newenvironment{mermaid}{~~~ <div style="text-align:center" class="mermaid">~~~}{~~~</div>~~~}
\newcommand{\backtotop}{~~~ <button onclick="topFunction()" id="myBtn" title="Go to top">Top</button> ~~~}
\newcommand{\mytoc}{
\center{目次}
\toc
}
\newcommand{\html}[1]{~~~#1~~~}
\newenvironment{center}{
\html{<div style="text-align:center">}
}{
\html{</div>}
}
\newcommand{\titleimage}[2]{
@@titleimage
~~~
<img src="!#1" alt="" >
<div style="text-align:right; font-size:small; color:grey">(src=!#2)</div>
~~~
@@
}
\newcommand{\luminous}[1]{
~~~
<div style="text-align:center" >
<a href="!#1" class="zoom"><img src="!#1" alt="" style="padding:0"></a>
</div>
~~~
}
\newcommand{\card}[5]{
~~~
<a class="card" href="!#4">
  <span class="card-img"><img src="!#1" alt="" loading="lazy"></span>
  <span class="card-body">
    <span class="card-meta">!#5</span>
    <span class="card-title">!#2</span>
    <span class="card-text">!#3</span>
  </span>
</a>
~~~
}
\newcommand{\textcard}[3]{
~~~
<a class="card card--text" href="!#3">
  <span class="card-body">
    <span class="card-title">!#1</span>
    <span class="card-text">!#2</span>
  </span>
</a>
~~~
}

\newcommand{\playgame}[3]{
~~~
<div class="game-play" data-src="!#1" data-title="!#2">
  <button type="button" class="game-play__start"><img src="!#3" alt=""><span class="game-play__label">▶ ブラウザで遊ぶ</span></button>
  <div class="game-play__bar"><button type="button" class="game-play__full" hidden>全画面にする</button><a href="!#1" target="_blank" rel="noopener">新しいタブで開く</a></div>
</div>
<script src="/libs/game/play.js" defer></script>
~~~
}

\newcommand{\prettyshow}[1]{
@@code-output \output{#1} @@
}


\newcommand{\prevnext}[4]{
~~~
  <div class="prev-next-link">
  <a class="prev-link" href="!#1">
    <p class="prev-next-label">前の記事</p>
    <p>
      #2
    </p>
  </a>
  <a class="next-link" href="!#3">
    <p class="prev-next-label">次の記事</p>
    <p>
      #4
    </p>
  </a>
</div>
~~~
}
\newcommand{\next}[2]{
  ~~~
  <div class="prev-next-link">
  <a class="next-link" href="!#1">
    <p class="prev-next-label">次の記事</p>
    <p>
      #2
    </p>
  </a>
</div>
~~~
}
\newcommand{\prev}[2]{
  ~~~
  <div class="prev-next-link">
  <a class="prev-link" href="!#1">
    <p class="prev-next-label">前の記事</p>
    <p>
      #2
    </p>
  </a>
</div>
~~~
}

\newcommand{\yozakura}[1]{
  ~~~<p style="font-family:yozakura;font-size:xx-large">#1</p>~~~
}

<!-- シェアボタン -->
\newcommand{\share}[2]{
~~~
<div class="share">
  <span class="share__label">Share</span>
  <a class="share--x" href="https://x.com/intent/post?url=https://hanafsky.com/!#1&text=!#2" target="_blank" rel="nofollow noopener" aria-label="Xで共有"><svg viewBox="0 0 24 24" aria-hidden="true"><path fill="currentColor" d="M18.24 2.25h3.31l-7.23 8.26 8.5 11.24h-6.66l-5.21-6.82-5.97 6.82H1.68l7.73-8.84L1.25 2.25h6.83l4.71 6.23zm-1.16 17.52h1.83L7.08 4.13H5.12z"/></svg></a>
  <a class="share--facebook" href="https://www.facebook.com/sharer/sharer.php?u=https://hanafsky.com/!#1" target="_blank" rel="nofollow noopener" aria-label="Facebookで共有"><i class="fab fa-facebook-f"></i></a>
  <a class="share--hatena" href="https://b.hatena.ne.jp/add?mode=confirm&url=https://hanafsky.com/!#1&title=!#2" target="_blank" rel="nofollow noopener" aria-label="はてなブックマークに追加"><span class="icon-hatena"></span></a>
  <a class="share--line" href="https://social-plugins.line.me/lineit/share?url=https://hanafsky.com/!#1" target="_blank" rel="nofollow noopener" aria-label="LINEで送る"><span class="icon-line"></span></a>
  <button class="share--copy" type="button" aria-label="リンクをコピー" onclick="navigator.clipboard.writeText('https://hanafsky.com/!#1').then(() => this.classList.add('is-copied'))"><i class="fas fa-link"></i></button>
</div>
~~~
}

<!-- ピンクのマーカー -->
\newcommand{\marker}[1]{
  ~~~<span class="marker">#1</span>~~~
}

<!-- クリップボードにコピー -->
\newcommand{\copy}[1]{
  ~~~
  <input type="text" value="!#1" id="copytoclipboard">
  <button onclick="CopyToClipboard()" onmouseout="outFunc">コピーする</button>
  ~~~
}


\newcommand{\iframe}[1]{
  ~~~
  <iframe src="!#1" width="100%" height="300px">
  このページはiframe対応ブラウザでご覧ください。
  </iframe>
  ~~~
}

\newcommand{\author}[1]{
  ~~~
  <div class="balloon">
    <div class="faceicon">
    <img src="/assets/design/author3.png" alt="author">
    </div>
    <div class="chatting">
      <div class="says">
      <p>#1</p>
      </div>
    </div>
  </div>
  ~~~
}