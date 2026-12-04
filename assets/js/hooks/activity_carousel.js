export const ActivityCarousel = {
  mounted() {
    this.track = this.el.querySelector("[data-carousel-track]")
    this.cards = Array.from(this.el.querySelectorAll("[data-carousel-card]"))
    this.dots = Array.from(this.el.querySelectorAll("[data-carousel-dot]"))
    this.originalCards = this.cards.filter(card => card.dataset.carouselClone !== "true")

    if (
      !this.track ||
      this.originalCards.length < 2 ||
      this.cards.length !== this.originalCards.length + 2 ||
      this.dots.length !== this.originalCards.length
    ) return

    this.index = 0
    this.activeCardIndex = this.cards.indexOf(this.originalCards[0])
    this.timer = null
    this.scrollEndTimer = null
    this.scrollFrame = null
    this.pointerInside = false
    this.focusWithin = false
    this.visible = true
    this.mobileQuery = window.matchMedia("(max-width: 1023px)")
    this.reducedMotionQuery = window.matchMedia("(prefers-reduced-motion: reduce)")

    this.updateDots = () => {
      this.dots.forEach((dot, index) => {
        dot.setAttribute("aria-current", index === this.index ? "true" : "false")
        dot.firstElementChild?.setAttribute("data-active", String(index === this.index))
      })
    }

    this.closestCardIndex = () => {
      const trackCenter = this.track.getBoundingClientRect().left + this.track.clientWidth / 2

      return this.cards.reduce((bestIndex, card, index) => {
        const rect = card.getBoundingClientRect()
        const cardCenter = rect.left + rect.width / 2
        const bestRect = this.cards[bestIndex].getBoundingClientRect()
        const bestCenter = bestRect.left + bestRect.width / 2

        return Math.abs(cardCenter - trackCenter) < Math.abs(bestCenter - trackCenter)
          ? index
          : bestIndex
      }, 0)
    }

    this.setActiveCard = cardIndex => {
      const activeCard = this.cards[cardIndex]
      if (!activeCard) return

      this.activeCardIndex = cardIndex
      this.index = Number(activeCard.dataset.carouselIndex)
      this.updateDots()
    }

    this.goTo = (index, behavior = "smooth") => {
      const cardIndex = (index + this.originalCards.length) % this.originalCards.length
      const targetCard = this.originalCards[cardIndex]
      this.goToCard(this.cards.indexOf(targetCard), behavior)
    }

    this.goToCard = (cardIndex, behavior = "smooth") => {
      const targetCard = this.cards[cardIndex]
      if (!targetCard) return

      this.activeCardIndex = cardIndex
      if (behavior === "auto") this.setActiveCard(cardIndex)
      targetCard.scrollIntoView({ behavior, block: "nearest", inline: "center" })
    }

    this.updatePlayback = () => {
      const shouldPlay =
        this.mobileQuery.matches &&
        !this.reducedMotionQuery.matches &&
        !document.hidden &&
        this.visible &&
        !this.pointerInside &&
        !this.pointerDown &&
        !this.focusWithin

      if (shouldPlay && !this.timer) {
        this.timer = window.setInterval(() => {
          this.goToCard(this.activeCardIndex + 1)
        }, 2000)
      } else if (!shouldPlay && this.timer) {
        window.clearInterval(this.timer)
        this.timer = null
      }

    }

    this.dots.forEach((dot, index) => {
      dot.addEventListener("click", () => {
        this.goTo(index, this.reducedMotionQuery.matches ? "auto" : "smooth")
      })
    })

    this.onTrackScroll = () => {
      if (!this.scrollFrame) {
        this.scrollFrame = requestAnimationFrame(() => {
          this.scrollFrame = null
          this.setActiveCard(this.closestCardIndex())
        })
      }

      window.clearTimeout(this.scrollEndTimer)
      this.scrollEndTimer = window.setTimeout(() => {
        if (this.pointerDown) return

        const closestCardIndex = this.closestCardIndex()
        const closestCard = this.cards[closestCardIndex]
        this.setActiveCard(closestCardIndex)

        if (closestCard.dataset.carouselClone === "true") {
          const originalCard = this.originalCards.find(
            card => Number(card.dataset.carouselIndex) === this.index
          )
          this.goToCard(this.cards.indexOf(originalCard), "auto")
        }
      }, 120)
    }
    this.track.addEventListener("scroll", this.onTrackScroll, { passive: true })

    this.el.addEventListener("pointerenter", event => {
      if (event.pointerType !== "touch") {
        this.pointerInside = true
        this.updatePlayback()
      }
    })
    this.el.addEventListener("pointerleave", event => {
      if (event.pointerType !== "touch") {
        this.pointerInside = false
        this.updatePlayback()
      }
    })
    this.el.addEventListener("focusin", () => {
      this.focusWithin = true
      this.updatePlayback()
    })
    this.el.addEventListener("focusout", () => {
      requestAnimationFrame(() => {
        this.focusWithin = this.el.contains(document.activeElement)
        this.updatePlayback()
      })
    })
    this.el.addEventListener("pointerdown", () => {
      this.pointerDown = true
      this.updatePlayback()
    })
    this.el.addEventListener("pointerup", () => {
      this.pointerDown = false
      this.updatePlayback()
      this.onTrackScroll()
    })
    this.el.addEventListener("pointercancel", () => {
      this.pointerDown = false
      this.updatePlayback()
      this.onTrackScroll()
    })

    this.visibilityObserver = new IntersectionObserver(([entry]) => {
      this.visible = entry.isIntersecting
      this.updatePlayback()
    })
    this.visibilityObserver.observe(this.el)

    this.goToCard(this.activeCardIndex, "auto")

    this.onPreferenceChange = () => this.updatePlayback()
    this.mobileQuery.addEventListener("change", this.onPreferenceChange)
    this.reducedMotionQuery.addEventListener("change", this.onPreferenceChange)
    document.addEventListener("visibilitychange", this.onPreferenceChange)

    this.updateDots()
    this.updatePlayback()
  },

  destroyed() {
    if (this.timer) window.clearInterval(this.timer)
    if (this.scrollEndTimer) window.clearTimeout(this.scrollEndTimer)
    if (this.scrollFrame) cancelAnimationFrame(this.scrollFrame)
    this.track?.removeEventListener("scroll", this.onTrackScroll)
    this.visibilityObserver?.disconnect()
    this.mobileQuery?.removeEventListener("change", this.onPreferenceChange)
    this.reducedMotionQuery?.removeEventListener("change", this.onPreferenceChange)
    document.removeEventListener("visibilitychange", this.onPreferenceChange)
  }
}
