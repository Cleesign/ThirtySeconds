# 30 Seconds for iOS

The 30 Seconds party game as a native iPhone app, ready to install with Sideloadly.
The app shows the game in a full-screen web view. Everything (game, fonts, 3D dice) is
bundled inside the app, so it works offline. Players, the leaderboard and a game in progress
are saved on the phone. The app follows the phone's light/dark setting and keeps the screen on.

## Get the .ipa

Every push to `main` builds the app on GitHub's macOS machines (see **Actions**).
When the build finishes, download `ThirtySeconds.ipa` from the newest entry under **Releases**.
To rebuild without changes: Actions → Build IPA → Run workflow.

## Install with Sideloadly

1. Connect your iPhone to your computer with a cable and open Sideloadly.
2. Drag `ThirtySeconds.ipa` into Sideloadly, enter your Apple ID, and press **Start**.
3. On the iPhone, turn on **Settings → Privacy & Security → Developer Mode** (the phone restarts).
4. Trust your Apple ID under **Settings → General → VPN & Device Management**.

With a free Apple ID the app expires after 7 days; install it again with Sideloadly to renew.
Your players and leaderboard are kept when you reinstall over the existing app.

## Project layout

- `ThirtySeconds/Web/index.html`: the game (from the claude.ai artifact, pointed at local files)
- `ThirtySeconds/Web/vendor/`: fonts and three.js r128 (for the 3D dice)
- `ThirtySeconds/GameView.swift`: the web view, plus the bridge that turns vibration calls into iPhone haptics
- `project.yml`: XcodeGen project spec (the `.xcodeproj` is generated, not committed)
- `.github/workflows/build-ipa.yml`: the cloud build

## Updating the game

Replace `ThirtySeconds/Web/index.html` with the new version from claude.ai, then point it at the
local files again: the Google Fonts `<link>` becomes `vendor/fonts.css` and the three.js
`<script>` becomes `vendor/three.min.js`.
