# Dhun

A music app for iPhone (iOS 26 or later) that plays from YouTube Music.

Dhun is a modified version of [Lily](https://github.com/Visxoz/Lily-ios) by Visxoz, commit `f19e7990db30e3d15f30e1e45aa08f2872c8f698`, changed on 28 December 2026.
Changes: name, logo, app icons, colours and bundle ID; Lily's update checker and the third-party Lossless option are off.
Both are under the [GNU GPL v3](LICENSE). If you share the app, you must share this source too.

Dhun is unofficial and not affiliated with YouTube, Google or Lily. It uses YouTube's undocumented API, which is against
YouTube's terms. It works without signing in. If you do sign in, use a spare Google account.

## Get it on your iPhone

### Without Xcode
1. Create a public GitHub repository and push this folder to its `main` branch, including the hidden `.github` folder.
2. Open **Actions > Build Dhun**, wait for the green tick, then download **Dhun** under Artifacts and unzip it to get `Dhun.ipa`.
3. Install `Dhun.ipa` with AltStore Classic or SideStore, using your Apple ID.

### With Xcode 27.2
Open `Lily.xcodeproj`. In **Signing & Capabilities**, pick your Apple ID as the team for both the Lily and LilyWidget targets.
Connect the iPhone, select it and press Run.

With a free Apple ID the app must be refreshed every 7 days.

## Make it yours
- Name: `CFBundleDisplayName` in the project's build settings
- Colours: `App/Sources/Theme/Theme.swift`
- Logo: `App/Sources/Theme/LilyMark.swift` and `App/Resources/AppIcon.icon`

Code names such as `LilyApp` are unchanged, so later fixes from Lily are easy to merge.
