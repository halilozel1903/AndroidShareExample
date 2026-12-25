# Android Share Example

[![CI](https://github.com/halilozel1903/AndroidShareExample/actions/workflows/ci.yml/badge.svg)](https://github.com/halilozel1903/AndroidShareExample/actions/workflows/ci.yml)

Write a message and send it to any app on the phone with the Android share sheet. The whole app is one file with Jetpack Compose, in English and Turkish.

## Screenshots

| Message | Share sheet |
| :---: | :---: |
| <img src="docs/screenshots/message.png" width="220" alt="Message"> | <img src="docs/screenshots/sheet.png" width="220" alt="Share sheet"> |

## How it works

An intent with `ACTION_SEND` says what to share, and `createChooser` shows every app that can take it:

```kotlin
val send = Intent(Intent.ACTION_SEND)
    .setType("text/plain")
    .putExtra(Intent.EXTRA_TEXT, message)
startActivity(Intent.createChooser(send, null))
```

The app needs no permission and does not have to know the other apps. The code is in [`MainActivity`](app/src/main/java/ozel/halil/com/share/MainActivity.kt).

## Run it

Open the project in a current Android Studio and run the `app` configuration, or build it from the command line with JDK 21:

```bash
git clone https://github.com/halilozel1903/AndroidShareExample.git
cd AndroidShareExample
./gradlew installDebug
```
