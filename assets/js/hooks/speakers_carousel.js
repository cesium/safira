export const SpeakersCarousel = {
  mounted() {
    this.scrollToSelected("instant")

    this.el.addEventListener("scroll", () => this.select())
    this.el.addEventListener("scrollend", () => {
      this.jumping = false
      this.select()
    })
  },

  updated() {
    if (this.requested === this.selected()) this.requested = null
    else if (!this.requested) this.scrollToSelected("smooth")
  },

  selected() {
    return this.el.querySelector("[aria-current]").closest("li")
  },

  // every item has the same width, so the scroll position gives the current one
  current() {
    const [first, second] = this.el.children
    if (!second) return first
    return this.el.children[Math.round(this.el.scrollLeft / (second.offsetLeft - first.offsetLeft))]
  },

  select() {
    const item = this.current()
    if (item === this.selected()) this.jumping = false
    if (!item || this.jumping || item === (this.requested || this.selected())) return

    this.requested = item
    this.js().patch(item.querySelector("a").getAttribute("href"), { replace: true })
  },

  scrollToSelected(behavior) {
    const left = this.selected().offsetLeft - this.el.firstElementChild.offsetLeft
    this.jumping = this.current() !== this.selected()
    this.el.scrollTo({ left, behavior })
  }
}
