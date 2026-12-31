const SPEED = 12
const FADE_DISTANCE = 10

const mod = (value, count) => ((value % count) + count) % count

export const HighlightedSpeakers = {
  mounted() {
    this.slides = [...this.el.querySelectorAll("[data-slide]")]
    this.panels = [...this.el.querySelectorAll("[data-panels]")]
    this.position = 0
    this.target = 0
    this.velocity = 0

    this.el.querySelector("[data-previous]").addEventListener("click", () => this.move(-1))
    this.el.querySelector("[data-next]").addEventListener("click", () => this.move(1))
    this.placeSlides()
  },

  move(step) {
    this.target += step
    this.panels.forEach(({ children }) => {
      const current = children[mod(this.target, children.length)]
      for (const panel of children) panel.toggleAttribute("data-current", panel === current)
    })

    if (matchMedia("(prefers-reduced-motion: reduce)").matches) this.position = this.target
    this.frame ||= requestAnimationFrame(now => this.animate(now, now))
  },

  animate(now, previous) {
    const elapsed = Math.min((now - previous) / 1000, 0.03)
    const distance = this.target - this.position
    this.velocity += (distance * SPEED - this.velocity * 2) * SPEED * elapsed
    this.position += this.velocity * elapsed
    this.placeSlides()

    const moving = Math.abs(distance) + Math.abs(this.velocity) > 0.001
    this.frame = moving && requestAnimationFrame(next => this.animate(next, now))
  },

  placeSlides() {
    const half = this.slides.length / 2
    this.slides.forEach((slide, index) => {
      const offset = mod(index - this.position + half, this.slides.length) - half
      const distance = Math.abs(offset)
      const push = Math.max(-1, Math.min(offset, 1))

      slide.style.left = `${50 + (offset + push) * 100}%`
      slide.style.width = `${300 - 200 * Math.min(distance, 1)}%`
      slide.style.opacity = 1 - distance / FADE_DISTANCE
    })
  }
}
