export const SpeakersCarousel = {
  mounted() {
    this.list = this.el.querySelector("ul")
    this.scrollToSelected("instant")

    this.list.addEventListener("click", () => (this.jumping = true))
    this.list.addEventListener("scroll", () => this.select(), { passive: true })
    this.list.addEventListener("scrollend", () => {
      this.jumping = false
      this.select()
    })
  },

  updated() {
    this.requested = this.selected()
    if (this.jumping) this.scrollToSelected("smooth")
    else this.select()
  },

  selected() {
    return this.list.querySelector("[aria-current]").closest("li")
  },

  // every item has the same width, so the scroll position gives the current one
  current() {
    const [first, second] = this.list.children
    if (!second) return first
    return this.list.children[Math.round(this.list.scrollLeft / (second.offsetLeft - first.offsetLeft))]
  },

  select() {
    const item = this.current()
    if (item === this.selected()) this.jumping = false
    else if (item && !this.jumping && item !== this.requested) {
      this.requested = item
      this.js().patch(item.querySelector("a").getAttribute("href"), { replace: true })
    }
  },

  scrollToSelected(behavior) {
    const left = this.selected().offsetLeft - this.list.firstElementChild.offsetLeft
    this.list.scrollTo({ left, behavior })
  }
}
