// ゲームの「遊ぶ」ボタン。押すまでは、ゲームのファイルを読み込まない
document.querySelectorAll('.game-play').forEach(function (box) {
  var start = box.querySelector('.game-play__start');
  var full = box.querySelector('.game-play__full');
  start.addEventListener('click', function () {
    var frame = document.createElement('iframe');
    frame.src = box.dataset.src;
    frame.title = box.dataset.title;
    frame.allow = 'autoplay; fullscreen';
    frame.addEventListener('load', function () { frame.focus(); });
    start.replaceWith(frame);
    if (frame.requestFullscreen) {
      full.hidden = false;
      full.addEventListener('click', function () { frame.requestFullscreen(); frame.focus(); });
    }
  });
});
