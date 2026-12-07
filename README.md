# EverythingHelper

A responsive website with 20 everyday tools and four word/math game modes.

## Run locally
Open `index.html` in a modern browser. No installation or build command is needed.

## Publish with GitHub Pages
1. Open repository **Settings → Pages** and choose **GitHub Actions** as the build and deployment source.
2. Open **Actions → Publish EverythingHelper** and use **Run workflow** (or push a new commit to `main`).
3. After the deployment finishes successfully, the site will be at the address below.

The GitHub Actions workflow in `.github/workflows/pages.yml` publishes the root folder whenever you push to `main`.

Expected public address:
https://penguinmay9-tech.github.io/EverythingHelper/

## Included
- 20 working tools: calculators, to-do list, notes, planner, countdown timer, goal tracker, flashcards, quiz maker, spelling practice, vocabulary builder, text tools, password generator, random picker and converters.
- Daily and unlimited Wordle and Mathle.
- Physical keyboard input for both games.
- Daily puzzles use the Europe/London calendar date.
- Notes, tasks, goals, flashcards, quiz questions and vocabulary are stored in this browser on the device being used.

Wordle loads an extended five-letter guess list when online and keeps a built-in word list for offline use. This is a client-side static site: there are no accounts or cloud syncing.
