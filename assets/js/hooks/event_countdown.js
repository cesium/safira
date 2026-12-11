export const EventCountdown = {
  mounted() {
    const targetTime = new Date(this.el.dataset.target).getTime();

    const updateCountdown = () => {
      const secondsLeft = Math.max(Math.floor((targetTime - Date.now()) / 1000), 0);
      const values = {
        days: Math.floor(secondsLeft / 86_400),
        hours: Math.floor((secondsLeft % 86_400) / 3_600),
        minutes: Math.floor((secondsLeft % 3_600) / 60),
        seconds: secondsLeft % 60
      };

      for (const [unit, value] of Object.entries(values)) {
        const element = this.el.querySelector(`#countdown-${unit}`);
        if (element) element.textContent = String(value).padStart(2, "0");
      }

      if (secondsLeft === 0) clearInterval(this.interval);
    };

    updateCountdown();
    this.interval = setInterval(updateCountdown, 1000);
  },

  destroyed() {
    clearInterval(this.interval);
  }
};
