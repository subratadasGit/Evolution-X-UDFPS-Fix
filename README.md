# UDFPS Animations & Icons for Evolution X

Standalone builds of the two resource-only apps that [Evolution X](https://evolution-x.org)'s
SystemUI uses for **in-display fingerprint (UDFPS) animations and icons**.

| App | Package | Contents |
|---|---|---|
| `UdfpsAnimations` | `org.evolution.udfps.animations` | 40 animation styles (~1,400 frames) |
| `UdfpsIcons` | `org.evolution.udfps.icons` | 184 fingerprint icons |

Some Evolution X builds don't include these apps. On those builds, the **UDFPS animation**
and **UDFPS icon** options in Settings do nothing and you only see the default ripple and icon.
Installing these two APKs brings the feature back. **No root needed.**

## Screenshots

<table>
  <tr>
    <th align="center">UDFPS animation picker</th>
    <th align="center">UDFPS icon picker</th>
  </tr>
  <tr>
    <td align="center"><img src="screenshots/udfps-animation-picker.png" alt="UDFPS animation picker in Evolver settings" width="300"></td>
    <td align="center"><img src="screenshots/udfps-icon-picker.png" alt="UDFPS icon picker in Evolver settings" width="300"></td>
  </tr>
</table>

<sub>Settings → Evolver → Themes, on a OnePlus 7 Pro running Evolution X 16.</sub>

---

## Contents

- [Screenshots](#screenshots)
- [Compatibility](#compatibility)
- [Install](#install)
- [Animation styles](#animation-styles)
- [Fingerprint icons](#fingerprint-icons)
- [Build from source](#build-from-source)
- [Troubleshooting](#troubleshooting)
- [How it works](#how-it-works)
- [Credits & license](#credits--license)

---

## Compatibility

| Requirement | Details |
|---|---|
| Fingerprint sensor | **In-display (UDFPS)** only. Side, rear and power-button sensors don't use this feature. |
| ROM | **[Evolution X](https://evolution-x.org)**. Built against Evolution X 16, branch [`bka`](https://github.com/Evolution-X/vendor_extras/tree/bka). Stock and other ROMs ignore these apps. |
| ROM build | Only needed if your build **doesn't already include** these apps. If it does, the feature already works and installing these APKs fails with "App not installed" because of the different signing key. |
| Android | 11 or newer (`minSdk 30`) |
| Tested on | OnePlus 7 Pro (guacamole), Evolution X 16 |

On other phones, the animation's position and size depend on the phone's device configuration,
so it may sit slightly off-centre.

**Check whether you need it:** in **Settings → Apps → See all apps** (show system apps), look for
"Udfps Animations" and "Udfps Icons". If they're already there, you don't need these APKs.

---

## Install

1. Download `UdfpsAnimations.apk` and `UdfpsIcons.apk` from this repo's
   [**Releases**](../../releases) page, or [build them yourself](#build-from-source).
2. Copy both APKs to your phone and open them in a file manager to install.
   If asked, allow the file manager to install unknown apps.
3. **Reboot the phone.** SystemUI only checks for these apps when it starts, so this step is required.
4. Open **Settings → Evolver → Themes** and choose:
   - **UDFPS animation**: any style except *None*
   - **UDFPS icon**: any icon
5. Lock the phone and touch the fingerprint sensor.

> Animations only play on the **lock screen and AOD**. They don't appear in in-app fingerprint
> prompts (banking apps, Play Store) or in Settings when enrolling a fingerprint.

After the first reboot, you can change the style or icon at any time without rebooting again.

---

## Animation styles

Index numbers come from `udfps_animation_styles` in
[`UdfpsAnimations/res/values/arrays.xml`](UdfpsAnimations/res/values/arrays.xml).

| # | Name | # | Name |
|---|---|---|---|
| 0 | None | 20 | Pulse (White) |
| 1 | Bloom | 21 | Rhythm |
| 2 | Cyber | 22 | Starlight |
| 3 | Electronic | 23 | Energy |
| 4 | Fireworks | 24 | McLaren |
| 5 | Keqing | 25 | Ripple |
| 6 | Magic | 26 | Scanning (Cyberpunk 2077) |
| 7 | Pacman | 27 | Stripe |
| 8 | Scan | 28 | Wave |
| 9 | Simple | 29 | DNA |
| 10 | Smoke | 30 | Future |
| 11 | Warp | 31 | Halo ring |
| 12 | Worm hole | 32 | Molecular |
| 13 | MIUI default | 33 | Fusion |
| 14 | MIUI AOD | 34 | Pulsar |
| 15 | Aurora (K30 Pro) | 35 | Supernova |
| 16 | Aurora (Mi 10 Ultra) | 36 | Genshin fire |
| 17 | Light | 37 | Bubble |
| 18 | Pop | 38 | Stardust |
| 19 | Pulse | 39 | Swirl |

---

## Fingerprint icons

184 icons in total. The full list is `udfps_icons` in
[`UdfpsIcons/res/values/arrays.xml`](UdfpsIcons/res/values/arrays.xml).

| # | Icons |
|---|---|
| 0 | Default (the ROM's normal icon) |
| 1 | Evolution X |
| 2 | MIUI |
| 3–6 | OnePlus, OnePlus Cyberpunk 2077, OnePlus Rainbow |
| 7–27 | Default variants, Huawei and misc styles |
| 28–53 | Themed: Arc Reactor, Batman, Captain America, Pokéball, Spider-Man, McLaren and more |
| 54–88 | Honkai: Star Rail: Coreflames, Paths and element types |
| 89–182 | Honkai: Star Rail profile pictures |
| 183 | Transparent (no visible icon) |

---

## Build from source

These are plain resource-only apps, so you don't need Gradle or an Android Studio project.
Only the Android SDK command-line tools are used.

### 1. Install the tools

| Tool | Where to get it | Used for |
|---|---|---|
| [Android Studio](https://developer.android.com/studio) | developer.android.com/studio | Installs the SDK and a bundled JDK |
| Android SDK Build-Tools | Android Studio → **Tools → SDK Manager → SDK Tools** ([guide](https://developer.android.com/studio/intro/update)) | [`aapt2`](https://developer.android.com/tools/aapt2), [`zipalign`](https://developer.android.com/tools/zipalign), [`apksigner`](https://developer.android.com/tools/apksigner) |
| Android SDK Platform (API 30+) | SDK Manager → **SDK Platforms** | `android.jar` to link against |
| JDK (bundled with Android Studio) | `C:\Program Files\Android\Android Studio\jbr` | [`keytool`](https://docs.oracle.com/en/java/javase/21/docs/specs/man/keytool.html) and running `apksigner` |
| [Git](https://git-scm.com/downloads) | git-scm.com | Cloning this repo or the upstream source |

Default SDK location on Windows: `%LOCALAPPDATA%\Android\Sdk`

### 2. Get the source

Clone this repository:

```powershell
git clone https://github.com/<your-username>/<this-repo>.git
cd <this-repo>
```

Or fetch the latest resources straight from Evolution X, downloading only the two folders
you need with a sparse checkout:

```powershell
git clone --depth 1 --branch bka --filter=blob:none --sparse https://github.com/Evolution-X/vendor_extras.git
cd vendor_extras
git sparse-checkout set themes/udfps/UdfpsAnimations themes/udfps/UdfpsIcons
```

Then copy `themes/udfps/UdfpsAnimations` and `themes/udfps/UdfpsIcons` next to `build.ps1`.

### 3. Create a signing key (one time)

```powershell
New-Item -ItemType Directory -Force C:\keys
& "C:\Program Files\Android\Android Studio\jbr\bin\keytool.exe" -genkeypair -keystore C:\keys\udfps.jks -storetype PKCS12 -alias udfps -keyalg RSA -keysize 4096 -validity 10000 -dname "CN=UdfpsAnimations"
```

> ⚠️ Keep the keystore and its password **private and backed up**. Never commit them.
> Updates must be signed with the same key, or Android refuses to install them over the old version.

### 4. Build

```powershell
powershell -ExecutionPolicy Bypass -File .\build.ps1 -Keystore C:\keys\udfps.jks -KeyAlias udfps
```

The script asks for the keystore password, then:

- uses the newest installed build-tools and SDK platform
- builds, aligns, signs (APK Signature Scheme v2 + v3) and verifies both apps
- writes `out\UdfpsAnimations.apk` and `out\UdfpsIcons.apk`

Optional parameters: `-SdkPath`, `-JdkPath`, `-MinSdk` (default 30).
To skip the password prompt, set `$env:UDFPS_KS_PASS` first.

### Manual build (what the script does)

```powershell
$BT  = "$env:LOCALAPPDATA\Android\Sdk\build-tools\<version>"
$JAR = "$env:LOCALAPPDATA\Android\Sdk\platforms\android-<API>\android.jar"

& "$BT\aapt2.exe" compile --dir UdfpsAnimations\res -o res.zip
& "$BT\aapt2.exe" link -o unsigned.apk -I $JAR --manifest UdfpsAnimations\AndroidManifest.xml --min-sdk-version 30 --target-sdk-version <API> res.zip
& "$BT\zipalign.exe" -p -f 4 unsigned.apk aligned.apk
& "$BT\apksigner.bat" sign --ks C:\keys\udfps.jks --ks-key-alias udfps --v1-signing-enabled false --v2-signing-enabled true --v3-signing-enabled true --out UdfpsAnimations.apk aligned.apk
```

Repeat with `UdfpsIcons` for the icons app. `apksigner` needs Java, so add
`C:\Program Files\Android\Android Studio\jbr\bin` to `PATH` or set `JAVA_HOME` to the `jbr` folder.

### 5. Verify (optional)

```powershell
& "$BT\aapt2.exe" dump badging out\UdfpsAnimations.apk          # package: name='org.evolution.udfps.animations'
& "$BT\aapt2.exe" dump resources out\UdfpsAnimations.apk        # array/udfps_animation_styles + drawables
& "$BT\apksigner.bat" verify --verbose out\UdfpsAnimations.apk  # v3 scheme: true
& "$BT\zipalign.exe" -c -p 4 out\UdfpsAnimations.apk            # Verification successful
```

With `minSdk 30`, `apksigner` writes only the v3 signature, so `v2: false` is expected.

---

## Troubleshooting

| Problem | Fix |
|---|---|
| Option shows in Settings but nothing changes, and you still see the old ripple | **Reboot.** SystemUI only checks for the apps when it starts. |
| Still nothing after rebooting | Make sure the animation isn't set to **0 = None**, then test on the **lock screen**. |
| "App not installed" | Your ROM already includes these apps (signed with the ROM key), so you don't need them. Or an older copy signed with a different key is installed: uninstall it first. |
| Icon picker is empty | `UdfpsIcons.apk` isn't installed. The animations and icons are two separate apps. |
| Animation slightly off-centre | Position comes from your phone's device configuration, not from these apps. |
| `build.ps1` "cannot be loaded because running scripts is disabled" | Run it with `powershell -ExecutionPolicy Bypass -File .\build.ps1 ...` |
| `apksigner` "JAVA_HOME is not set" | Pass `-JdkPath` pointing to the JDK, normally `C:\Program Files\Android\Android Studio\jbr`. |

---

## How it works

Both apps contain only resources (`android:hasCode="false"`): images, animation-list XMLs and string arrays.
Evolution X loads them by package name:

- **SystemUI** (`UdfpsController` / `UdfpsAnimation`): at startup, checks whether
  `org.evolution.udfps.animations` is installed. If it is, each time the lock screen shows it reads
  `Settings.System.udfps_anim_style`, looks up that index in `udfps_animation_styles` and plays the
  matching `AnimationDrawable` when your finger touches the sensor.
- **SystemUI** (`UdfpsIconDrawable`): loads `udfps_icons` from `org.evolution.udfps.icons` and
  draws the icon selected in `Settings.System.udfps_icon`.
- **Settings** ([`packages_apps_Evolver`](https://github.com/Evolution-X/packages_apps_Evolver/tree/bka)):
  the pickers read titles and previews from the same arrays and save your selection.

Because SystemUI only does the "is it installed?" check at startup, a reboot is needed after the first install.

---

## Credits & license

- All artwork, resources and the SystemUI and Settings integration come from the
  **[Evolution X](https://github.com/Evolution-X)** project:
  [`vendor_extras/themes/udfps`](https://github.com/Evolution-X/vendor_extras/tree/bka/themes/udfps).
  Credit goes to the Evolution X team and the original artists.
- Licensed under the [Apache License 2.0](https://www.apache.org/licenses/LICENSE-2.0),
  as stated in the original file headers.
- This repository only repackages those resources and adds a standalone build script.
  It is not an official Evolution X project.

**Links**

- Evolution X website: https://evolution-x.org
- Evolution X on GitHub: https://github.com/Evolution-X
- Android Studio: https://developer.android.com/studio
- Android SDK build tools docs: https://developer.android.com/tools
