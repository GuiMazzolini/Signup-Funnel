// Updates signup step label and progress bar width from data attributes.
// Runs on first load and after Turbo navigations.

function initSignupProgressIndicators() {
  const indicators = document.querySelectorAll("[data-signup-progress]")

  indicators.forEach((element) => {
    const step = Number.parseInt(element.dataset.currentStep, 10)
    const total = Number.parseInt(element.dataset.totalSteps, 10)

    if (!Number.isFinite(step) || !Number.isFinite(total) || total < 1) return

    const percent = Math.round((step / total) * 100)
    const text = element.querySelector("[data-signup-progress-text]")
    const fill = element.querySelector("[data-signup-progress-fill]")
    const track = element.querySelector("[data-signup-progress-track]")

    if (text) text.textContent = `Step ${step} of ${total}`
    if (fill) fill.style.width = `${percent}%`
    if (track) {
      track.setAttribute("aria-valuenow", String(step))
      track.setAttribute("aria-valuemax", String(total))
    }
  })
}

document.addEventListener("DOMContentLoaded", initSignupProgressIndicators)
document.addEventListener("turbo:load", initSignupProgressIndicators)
