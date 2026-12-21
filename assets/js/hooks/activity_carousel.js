const CARD_DURATION = 2000
const SCROLL_END_DELAY = 120
export const ActivityCarousel = {
  mounted() {
    this.track = this.el.querySelector("[data-carousel-track]")
    this.dots = [...this.el.querySelectorAll("[data-carousel-dot]")]
    this.reducedMotion = window.matchMedia("(prefers-reduced-motion: reduce)")
    this.pauses = new Set(["offscreen"])
    this.index = 1
    const cards = [...this.track.children]
    this.track.prepend(this.cloneCard(cards.at(-1)))
    this.track.append(this.cloneCard(cards[0]))
    this.dots.forEach((dot, index) => {
      dot.addEventListener("click", () => this.goTo(index + 1))
    })
    this.track.addEventListener("scroll", () => this.onScroll())
    this.el.addEventListener("pointerenter", () => this.setPaused("pointer", true))
    this.el.addEventListener("pointerleave", () => this.setPaused("pointer", false))
    this.el.addEventListener("focusin", event => {
      this.setPaused("focus", event.target.matches(":focus-visible"))
    })
    this.el.addEventListener("focusout", () => this.setPaused("focus", false))
    this.resizeObserver = new ResizeObserver(() => this.goTo(this.index, "instant"))
    this.resizeObserver.observe(this.track)
    this.visibilityObserver = new IntersectionObserver(([entry]) => {
      this.setPaused("offscreen", !entry.isIntersecting)
    })
    this.visibilityObserver.observe(this.dots[0])
  },
  cloneCard(card) {
    const clone = card.cloneNode(true)
    clone.classList.add("lg:hidden")
    clone.ariaHidden = "true"
    return clone
  },
  cardStep() {
    const [first, second] = this.track.children
    return second.offsetLeft - first.offsetLeft
  },
  activeDot() {
    return (this.index - 1 + this.dots.length) % this.dots.length
  },
  goTo(index, behavior = this.reducedMotion.matches ? "instant" : "smooth") {
    this.track.scrollTo({ left: index * this.cardStep(), behavior })
  },
  onScroll() {
    this.index = Math.round(this.track.scrollLeft / this.cardStep())
    this.dots.forEach((dot, index) => {
      dot.setAttribute("aria-current", index === this.activeDot())
    })
    this.setPaused("scroll", true)
    clearTimeout(this.scrollEndTimer)
    this.scrollEndTimer = setTimeout(() => {
      const index = this.activeDot() + 1
      if (index !== this.index) this.goTo(index, "instant")
      this.setPaused("scroll", false)
    }, SCROLL_END_DELAY)
  },
  setPaused(reason, paused) {
    if (paused) this.pauses.add(reason)
    else this.pauses.delete(reason)
    if (this.pauses.size > 0 || this.reducedMotion.matches) {
      this.progress?.cancel()
      this.progress = null
    } else if (!this.progress) {
      const bar = this.dots[this.activeDot()].querySelector("[data-carousel-progress]")
      this.progress = bar.animate(
        { scale: ["0 1", "1 1"] },
        { duration: CARD_DURATION, fill: "forwards" }
      )
      this.progress.onfinish = () => this.goTo(this.index + 1)
    }
  },
  destroyed() {
    clearTimeout(this.scrollEndTimer)
    this.progress?.cancel()
    this.resizeObserver.disconnect()
    this.visibilityObserver.disconnect()
  }
}
