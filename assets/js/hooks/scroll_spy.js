export const ScrollSpy = {
  mounted() {
    this.links = [...this.el.querySelectorAll("a[href^='#']")]
    this.sections = this.links.map(link => document.querySelector(link.getAttribute("href")))

    this.el.addEventListener("click", e => {
      const link = e.target.closest("a[href^='#']")
      const target = link && document.querySelector(link.getAttribute("href"))
      if (!target) return
      e.preventDefault()

      this.setActive(link)
      this.lockUntilScrollEnds()
      target.scrollIntoView({ behavior: "smooth" })
      history.replaceState(history.state, "", link.getAttribute("href"))
    })

    this.onScroll = () => {
      if (this.locked || this.frame) return
      this.frame = requestAnimationFrame(() => {
        this.frame = null
        this.update()
      })
    }
    window.addEventListener("scroll", this.onScroll, { passive: true })
    this.update()
  },

  update() {
    const line = window.innerHeight * 0.4
    let index = 0
    this.sections.forEach((section, i) => {
      if (section && section.getBoundingClientRect().top <= line) index = i
    })

    const atBottom = window.innerHeight + window.scrollY >= document.documentElement.scrollHeight - 2
    if (atBottom) index = this.links.length - 1

    this.setActive(this.links[index])
  },

  lockUntilScrollEnds() {
    this.locked = true
    clearTimeout(this.unlockTimer)

    const unlock = () => {
      this.locked = false
      clearTimeout(this.unlockTimer)
      window.removeEventListener("scrollend", unlock)
    }
    window.addEventListener("scrollend", unlock, { once: true })
    this.unlockTimer = setTimeout(unlock, 1000)
  },

  setActive(activeLink) {
    if (!activeLink) return
    this.links.forEach(link => link.toggleAttribute("data-active", link === activeLink))

    if (this.el.scrollWidth > this.el.clientWidth) {
      this.el.scrollTo({
        left: activeLink.offsetLeft - this.el.clientWidth / 2 + activeLink.offsetWidth / 2
      })
    }
  },

  destroyed() {
    window.removeEventListener("scroll", this.onScroll)
    cancelAnimationFrame(this.frame)
    clearTimeout(this.unlockTimer)
  }
}
