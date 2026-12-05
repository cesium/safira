export const SpeakersCarousel = {
  mounted() {
    this.list().addEventListener("scroll", () => this.moveGlow(), { passive: true })
    this.scrollToSelected("instant")
  },

  updated() {
    this.scrollToSelected("smooth")
  },

  list() {
    return this.el.querySelector("#speakers-carousel-list")
  },

  selected() {
    return this.list().querySelector("[aria-current]")?.closest("li")
  },

  scrollToSelected(behavior) {
    const list = this.list()
    const selected = this.selected()
    if (!selected) return

    const paddingLeft = parseFloat(getComputedStyle(list).paddingLeft)
    const offset = selected.getBoundingClientRect().left - list.getBoundingClientRect().left
    list.scrollTo({ left: list.scrollLeft + offset - paddingLeft, behavior })
    this.moveGlow()
  },

  moveGlow() {
    const selected = this.selected()
    if (!selected) return

    const x = selected.getBoundingClientRect().left - this.el.getBoundingClientRect().left
    this.el.querySelector("#speakers-carousel-glow").style.translate = `${x}px 0`
  }
}
