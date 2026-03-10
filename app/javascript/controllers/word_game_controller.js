import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [
    "startScreen", "activeScreen", "doneScreen",
    "wordDisplay", "translationDisplay", "wordCard",
    "countdown", "wordCountdown", "timerBar",
    "durationButtons", "difficultyButtons"
  ]
  static values = { randomWordUrl: String }

  connect() {
    this.selectedDuration = 60
    this.selectedDifficulty = "easy"
    this.interval = null
  }

  disconnect() {
    clearInterval(this.interval)
  }

  selectDuration(event) {
    this.selectedDuration = parseInt(event.currentTarget.dataset.value)
    this.durationButtonsTargets.forEach(btn => btn.classList.remove("btn--active"))
    event.currentTarget.classList.add("btn--active")
  }

  selectDifficulty(event) {
    this.selectedDifficulty = event.currentTarget.dataset.value
    this.difficultyButtonsTargets.forEach(btn => btn.classList.remove("btn--active"))
    event.currentTarget.classList.add("btn--active")
  }

  start() {
    this.totalSecondsLeft = this.selectedDuration
    this.wordSecondsLeft = 15

    this.startScreenTarget.classList.add("hidden")
    this.activeScreenTarget.classList.remove("hidden")
    this.doneScreenTarget.classList.add("hidden")

    this.updateCountdown()
    this.updateTimerBar()
    this.fetchWord()

    this.interval = setInterval(() => {
      this.totalSecondsLeft--
      this.wordSecondsLeft--

      this.updateCountdown()
      this.updateTimerBar()
      this.wordCountdownTarget.textContent = Math.max(this.wordSecondsLeft, 0)

      if (this.wordSecondsLeft <= 0) {
        this.wordSecondsLeft = 15
        this.fetchWord()
      }

      if (this.totalSecondsLeft <= 0) {
        clearInterval(this.interval)
        this.interval = null
        this.showDone()
      }
    }, 1000)
  }

  async fetchWord() {
    const url = `${this.randomWordUrlValue}?difficulty=${this.selectedDifficulty}`
    try {
      const response = await fetch(url)
      if (!response.ok) throw new Error("Network error")
      const data = await response.json()
      this.displayWord(data.content, data.translation)
    } catch {
      this.displayWord("—", "")
    }
  }

  displayWord(content, translation) {
    this.wordCardTarget.classList.add("word-card--fading")
    setTimeout(() => {
      this.wordDisplayTarget.textContent = content
      this.translationDisplayTarget.textContent = translation
      this.wordCardTarget.classList.remove("word-card--fading")
    }, 200)
  }

  updateCountdown() {
    const m = Math.floor(this.totalSecondsLeft / 60)
    const s = String(this.totalSecondsLeft % 60).padStart(2, "0")
    this.countdownTarget.textContent = `${m}:${s}`
  }

  updateTimerBar() {
    const pct = (this.totalSecondsLeft / this.selectedDuration) * 100
    this.timerBarTarget.style.width = `${pct}%`
  }

  showDone() {
    this.activeScreenTarget.classList.add("hidden")
    this.doneScreenTarget.classList.remove("hidden")
  }

  reset() {
    this.doneScreenTarget.classList.add("hidden")
    this.startScreenTarget.classList.remove("hidden")
  }
}
