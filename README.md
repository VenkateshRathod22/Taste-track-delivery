# Taste Delivary rider app

The app your riders use: sign-up with documents and approval, going online, incoming delivery requests, pickup and drop-off with navigation, cash on delivery, proof of delivery, chat with the customer, and earnings.

Flutter (Android and iOS), built and tested with **Flutter 3.38.10** (`.fvmrc`). It uses the shared
packages in `../../packages/` by path, so keep the download's folder layout.

## Before you build

The full steps, with screenshots, are in the documentation: open `Documentation.html` at the top of
the download (included, to read offline) or https://docs.rapidcodes.io/rapidmart, section
**Mobile apps**.

1. **Your server.** In `lib/app_config.dart`, set `baseUrl` to your site, for example
   `'https://yourdomain.com'`. _(Connect the apps to your server)_
2. **Your Firebase project.** Run `flutterfire configure` in this folder. It replaces
   `android/app/google-services.json`, `ios/Runner/GoogleService-Info.plist` and
   `lib/firebase_options.dart` with your project's. _(Firebase for the apps)_
3. **Your app IDs and name.** The IDs are `com.rapidmart.rapidmart_delivery` (Android, `applicationId` in
   `android/app/build.gradle.kts`) and `com.rapidmart.rapidmartDelivery` (iOS bundle ID, in Xcode). Change them to your
   own before publishing, together with the app name and icons. _(Rename & rebrand)_

## Run

```bash
flutter pub get
flutter run
```

## Release builds and signing

- **Android:** create your upload key, then `android/key.properties` (storeFile, storePassword,
  keyAlias, keyPassword); release builds are signed with it. Build with
  `flutter build appbundle`. The app compiles against and targets Android API 36.
  _(Build for Android)_
- **iOS:** open `ios/Runner.xcworkspace` in Xcode, pick your team under Signing & Capabilities,
  then `flutter build ipa`. _(Build for iOS)_
