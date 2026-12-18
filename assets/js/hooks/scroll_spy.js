export const ScrollSpy = {
  mounted() {
    this.links = [...this.el.querySelectorAll("a[href^='#']")]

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
    this.links.forEach(link => {
      const section = document.querySelector(link.getAttribute("href"))
      if (section) this.observer.observe(section)
    })
  },

  setActive(id) {
    const activeLink = this.links.find(link => link.getAttribute("href") === `#${id}`)
    if (!activeLink) return
    this.links.forEach(link => link.toggleAttribute("data-active", link === activeLink))

    this.el.scrollTo({
      left: activeLink.offsetLeft - this.el.clientWidth / 2 + activeLink.offsetWidth / 2
    })
  },

  destroyed() {
    this.observer?.disconnect()
  }
}
