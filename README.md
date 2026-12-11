# Boss Battle Simulator — free unsigned iPhone IPA

This repository builds a **real unsigned `.ipa`** on a **free GitHub Actions `macos-latest` runner**. No Xcode locally, no Apple Developer membership, no Apple certificate, no provisioning profile, and no GitHub secrets are required.

The app is a SwiftUI + WKWebView wrapper for a **hosted Unity WebGL Boss Battle Simulator build**. The Unity build should include the persistent top-right **JS** joystick toggle generated in `BOSS-BATTLE-SIMULATOR-JoystickToggle`.

## Use

1. Build Unity WebGL and host it over **HTTPS**.
2. Run **Actions > iOS Build (Unsigned IPA) > Run workflow**.
3. Download the `.ipa` artifact.
4. Sideload it with **Sideloadly**, **AltStore**, **SideStore**, or another trusted re-signing tool using your Apple ID.

Inside the iPhone app, enter your hosted Unity WebGL URL. Once loaded, tap the Unity game’s top-right **JS** button to toggle joystick movement. A small gear at top-left opens app URL settings; it is not the joystick toggle.

## Free limits

- GitHub-hosted standard runners are free for public repositories; private repositories have included quota / billing limits.
- Free Apple ID sideloading through Sideloadly can have **7-day profile expiry**, app-count, device, and refresh limitations.
- An unsigned IPA must be re-signed before installation.
- App Store distribution requires paid Apple Developer Program membership and App Store Connect.
- Apple’s usual developer-account restrictions still apply when Sideloadly re-signs the app.
- No Unity WebGL game output is included; provide your own hosted HTTPS Unity WebGL build.