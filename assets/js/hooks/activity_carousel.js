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
    this.progressAnimation = null
    this.scrollEndTimer = null
    this.scrollFrame = null
    this.pointerInside = false
    this.focusWithin = false
    this.visible = true
    this.mobileQuery = window.matchMedia("(width < 64rem)")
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

      const cardRect = targetCard.getBoundingClientRect()
      const cardCenter = cardRect.left + cardRect.width / 2
      const trackCenter = this.track.getBoundingClientRect().left + this.track.clientWidth / 2
      this.track.scrollBy({ left: cardCenter - trackCenter, behavior })
      if (behavior === "smooth") this.onTrackScroll()
    }

    this.updatePlayback = () => {
      const shouldPlay =
        !this.destroying &&
        this.mobileQuery.matches &&
        !this.reducedMotionQuery.matches &&
        !document.hidden &&
        this.visible &&
        !this.pointerInside &&
        !this.pointerDown &&
        !this.focusWithin &&
        this.scrollEndTimer === null

      if (!shouldPlay) {
        this.progressAnimation?.cancel()
        this.progressAnimation = null
        return
      }

      if (this.progressAnimation) return

      const progress = this.dots[this.index]?.querySelector("[data-carousel-progress]")
      if (!progress) return

      const animation = progress.animate(
        [{ transform: "scaleX(0)" }, { transform: "scaleX(1)" }],
        { duration: 2000, easing: "linear", fill: "forwards" }
      )
      this.progressAnimation = animation
      animation.onfinish = () => {
        if (this.progressAnimation === animation) this.goToCard(this.activeCardIndex + 1)
      }
    }

    this.dots.forEach((dot, index) => {
      dot.addEventListener("click", () => {
        this.goTo(index, this.reducedMotionQuery.matches ? "auto" : "smooth")
      })
    })

    this.onTrackScroll = () => {
      if (!this.mobileQuery.matches) return

      if (!this.scrollFrame) {
        this.scrollFrame = requestAnimationFrame(() => {
          this.scrollFrame = null
          if (this.mobileQuery.matches) this.setActiveCard(this.closestCardIndex())
        })
      }

      window.clearTimeout(this.scrollEndTimer)
      this.scrollEndTimer = window.setTimeout(() => {
        this.scrollEndTimer = null
        if (!this.mobileQuery.matches || this.pointerDown) return

        const closestCardIndex = this.closestCardIndex()
        const closestCard = this.cards[closestCardIndex]
        this.setActiveCard(closestCardIndex)

        if (closestCard.dataset.carouselClone === "true") {
          const originalCard = this.originalCards.find(
            card => Number(card.dataset.carouselIndex) === this.index
          )
          this.goToCard(this.cards.indexOf(originalCard), "auto")
        }

        this.updatePlayback()
      }, 120)
      this.updatePlayback()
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
    this.onPointerEnd = () => {
      if (!this.pointerDown) return

      this.pointerDown = false
      this.onTrackScroll()
    }
    window.addEventListener("pointerup", this.onPointerEnd, true)
    window.addEventListener("pointercancel", this.onPointerEnd, true)
    window.addEventListener("blur", this.onPointerEnd)

    this.visibilityObserver = new IntersectionObserver(([entry]) => {
      this.visible = entry.isIntersecting
      this.updatePlayback()
    })
    this.visibilityObserver.observe(this.el)

    this.onBreakpointChange = () => {
      if (this.mobileQuery.matches) {
        this.goTo(this.index, "auto")
      } else {
        window.clearTimeout(this.scrollEndTimer)
        if (this.scrollFrame !== null) cancelAnimationFrame(this.scrollFrame)
        this.scrollEndTimer = null
        this.scrollFrame = null
      }

      this.updatePlayback()
    }

    this.onPreferenceChange = () => this.updatePlayback()
    this.mobileQuery.addEventListener("change", this.onBreakpointChange)
    this.reducedMotionQuery.addEventListener("change", this.onPreferenceChange)
    document.addEventListener("visibilitychange", this.onPreferenceChange)

    this.updateDots()
    this.onBreakpointChange()
  },

  destroyed() {
    this.destroying = true
    this.progressAnimation?.cancel()
    this.progressAnimation = null
    if (this.scrollEndTimer) window.clearTimeout(this.scrollEndTimer)
    if (this.scrollFrame) cancelAnimationFrame(this.scrollFrame)
    this.track?.removeEventListener("scroll", this.onTrackScroll)
    this.visibilityObserver?.disconnect()
    if (this.onPointerEnd) {
      window.removeEventListener("pointerup", this.onPointerEnd, true)
      window.removeEventListener("pointercancel", this.onPointerEnd, true)
      window.removeEventListener("blur", this.onPointerEnd)
    }
    this.mobileQuery?.removeEventListener("change", this.onBreakpointChange)
    this.reducedMotionQuery?.removeEventListener("change", this.onPreferenceChange)
    document.removeEventListener("visibilitychange", this.onPreferenceChange)
  }
}
