# EverythingHelper

A responsive website with 20 everyday tools and four word/math game modes.

## Run locally
Open `index.html` in a modern browser. No installation or build command is needed.

## Save behaviour
- **Guest mode:** progress is saved in this browser tab. Refreshing should keep it, but it is normally cleared when the tab is closed.
- **Local profile:** sign up or log in to keep progress after closing the tab, on this same browser and device.
- Local profiles are not real online accounts and do not sync to other devices. Clearing browser data can remove saved information.

## Publish with GitHub Pages
The GitHub Actions workflow in `.github/workflows/pages.yml` publishes the root folder whenever you push to `main`.

Live website:
https://penguinmay9-tech.github.io/EverythingHelper/

## GitHub-only hosting
- The site is static and runs directly in the browser; it does not need the Render API.
- Daily Wordle and Mathle answers are generated locally from the Europe/London date. Guesses and progress are saved in the current browser.
- The Admin button explains the static-hosting limitation. GitHub Pages cannot securely accept admin changes or store shared puzzle answers for all visitors without a backend.
- Local profiles and saved progress stay on the same browser/device; they are not cloud accounts or cross-device sync.

## Included
- 20 tools: calculators, to-do list, notes, planner, countdown timer, goal tracker, flashcards, quiz maker, spelling practice, vocabulary builder, text tools, password generator, random picker and converters.
- Daily and unlimited Wordle and Mathle.
- Physical keyboard input for both games.
- In-progress game boards and guesses are restored after refresh.
- Daily puzzles use the Europe/London calendar date.
