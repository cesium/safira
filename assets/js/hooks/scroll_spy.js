export const ScrollSpy = {
  mounted() {
    this.links = [...this.el.querySelectorAll("a[href^='#']")]
    this.indicator = this.el.querySelector("[data-indicator]")
    this.activeLink = this.links.find(link => link.hasAttribute("data-active"))

    this.el.addEventListener("click", e => {
      const link = e.target.closest("a[href^='#']")
      const target = link && document.querySelector(link.getAttribute("href"))
      if (!target) return
      e.preventDefault()
      target.scrollIntoView({ behavior: "smooth" })
      history.replaceState(history.state, "", link.getAttribute("href"))
    })

    this.observer = new IntersectionObserver(
      entries => entries.forEach(entry => entry.isIntersecting && this.setActive(entry.target.id)),
      { rootMargin: "-40% 0px -60% 0px" }
    )
    this.resizeObserver = new ResizeObserver(() => this.moveIndicator())
    this.links.forEach(link => {
      this.resizeObserver.observe(link)
      const section = document.querySelector(link.getAttribute("href"))
      if (section) this.observer.observe(section)
    })
  },

  setActive(id) {
    const activeLink = this.links.find(link => link.getAttribute("href") === `#${id}`)
    if (!activeLink) return
    this.activeLink = activeLink
    this.links.forEach(link => link.toggleAttribute("data-active", link === activeLink))
    this.moveIndicator()

    this.el.scrollTo({
      left: activeLink.offsetLeft - this.el.clientWidth / 2 + activeLink.offsetWidth / 2
    })
  },

  moveIndicator() {
    if (!this.activeLink) return
    this.links.forEach(link => this.indicator.classList.remove(...link.dataset.gradient.split(" ")))
    this.indicator.classList.add(...this.activeLink.dataset.gradient.split(" "))
    this.indicator.style.width = `${this.activeLink.offsetWidth}px`
    this.indicator.style.translate = `${this.activeLink.offsetLeft}px`
  },

  destroyed() {
    this.observer?.disconnect()
    this.resizeObserver?.disconnect()
  }
}
