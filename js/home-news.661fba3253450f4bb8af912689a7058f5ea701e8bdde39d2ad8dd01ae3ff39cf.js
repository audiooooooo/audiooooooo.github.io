(() => {
  // <stdin>
  var durationMs = 280;
  var reducedMotionMs = 120;
  var pageGap = 8;
  var maxQueued = 3;
  var easeOutCubic = "cubic-bezier(0.33, 1, 0.68, 1)";
  var swipeDistance = 40;
  function setUp(root) {
    const window_ = root.querySelector(".news-inset-faces");
    const faces = Array.from(root.querySelectorAll(".news-inset-face"));
    const title = root.querySelector(".news-inset-title");
    const dots = Array.from(root.querySelectorAll("[data-news-dot]"));
    const count = root.querySelector("[data-news-count]");
    const previousButton = root.querySelector("[data-news-previous]");
    const nextButton = root.querySelector("[data-news-next]");
    const n = faces.length;
    if (n < 2)
      return;
    let current = 0;
    let turning = false;
    const queue = [];
    const reducedMotion = window.matchMedia("(prefers-reduced-motion: reduce)");
    function showBar(index) {
      title.textContent = faces[index].dataset.title;
      dots.forEach((dot, i) => {
        dot.classList.toggle("is-current", i === index);
        if (i === index)
          dot.setAttribute("aria-current", "true");
        else
          dot.removeAttribute("aria-current");
      });
      if (count)
        count.textContent = `${index + 1} / ${n}`;
    }
    function setFront(face, inFront) {
      face.classList.toggle("is-away", !inFront);
      face.toggleAttribute("aria-hidden", !inFront);
      const link = face.querySelector("a");
      if (inFront)
        link.removeAttribute("tabindex");
      else
        link.setAttribute("tabindex", "-1");
    }
    function startTurn(target, direction) {
      const leaving = faces[current];
      const entering = faces[target];
      const hadFocus = leaving.contains(document.activeElement);
      turning = true;
      current = target;
      showBar(target);
      setFront(entering, true);
      if (hadFocus)
        entering.querySelector("a").focus({ preventScroll: true });
      let animations;
      if (reducedMotion.matches) {
        const options = { duration: reducedMotionMs, easing: "linear" };
        animations = [
          leaving.animate([{ opacity: 1 }, { opacity: 0 }], options),
          entering.animate([{ opacity: 0 }, { opacity: 1 }], options)
        ];
      } else {
        const step2 = (window_.clientWidth + pageGap) * direction;
        const options = { duration: durationMs, easing: easeOutCubic };
        animations = [
          leaving.animate([{ transform: "translateX(0)" }, { transform: `translateX(${-step2}px)` }], options),
          entering.animate([{ transform: `translateX(${step2}px)` }, { transform: "translateX(0)" }], options)
        ];
      }
      Promise.all(animations.map((a) => a.finished)).catch(() => {
      }).then(() => {
        setFront(leaving, leaving === faces[current]);
        turning = false;
        const next = queue.shift();
        if (next)
          startTurn(next.target, next.direction);
      });
    }
    function lastTarget() {
      return queue.length ? queue[queue.length - 1].target : current;
    }
    function request(target, direction) {
      if (turning) {
        if (queue.length < maxQueued)
          queue.push({ target, direction });
        return;
      }
      if (target !== current)
        startTurn(target, direction);
    }
    function step(direction) {
      request((lastTarget() + direction + n) % n, direction);
    }
    function showPage(target) {
      const from = lastTarget();
      if (target === from)
        return;
      const forward = (target - from + n) % n;
      request(target, forward <= n - forward ? 1 : -1);
    }
    previousButton.addEventListener("click", () => step(-1));
    nextButton.addEventListener("click", () => step(1));
    dots.forEach((dot) => dot.addEventListener("click", () => showPage(Number(dot.dataset.newsDot))));
    root.addEventListener("keydown", (event) => {
      if (event.key === "ArrowLeft") {
        step(-1);
        event.preventDefault();
      } else if (event.key === "ArrowRight") {
        step(1);
        event.preventDefault();
      }
    });
    let start = null;
    window_.addEventListener("pointerdown", (event) => {
      start = event.pointerType === "touch" ? { x: event.clientX, y: event.clientY } : null;
    });
    window_.addEventListener("pointerup", (event) => {
      if (!start)
        return;
      const dx = event.clientX - start.x;
      const dy = event.clientY - start.y;
      start = null;
      if (Math.abs(dx) > swipeDistance && Math.abs(dx) > Math.abs(dy))
        step(dx < 0 ? 1 : -1);
    });
    window_.addEventListener("pointercancel", () => {
      start = null;
    });
    [previousButton, nextButton, ...dots, count].forEach((el) => el && el.removeAttribute("hidden"));
    root.querySelector("[data-news-dots]")?.removeAttribute("hidden");
    root.classList.add("is-paged");
  }
  document.querySelectorAll("[data-news-inset]").forEach(setUp);
})();
