# week_2

Flutter lab project. The app currently used for the lab is `lib/mobile.dart`.

## Run the lab app on the web

### Neovim

1. Open this project folder in Neovim.
2. Run `:luafile .nvim/flutter_web.lua` once in the session.
3. Run `:FlutterWeb` (or press `<leader>fw`) to launch `lib/mobile.dart` in Chrome.
4. Save a Dart file to hot reload it. Run `:FlutterWebStop` to stop the app.

The Neovim helper starts Flutter in an embedded terminal and sends the reload command after the Flutter run prompt is ready.

### VS Code

1. Open this project folder in VS Code and install the **Dart** and **Flutter** extensions.
2. Open **Run and Debug** and choose **Flutter Web (Chrome)**.
3. Press `F5` to launch `lib/mobile.dart` in Chrome. Save a Dart file to hot reload it automatically.

To run it from a terminal, use `flutter run -d chrome -t lib/mobile.dart`. The regular `flutter run -d chrome` command starts `lib/main.dart` instead.

## Project layout

```text
assets/images/       Image assets
archive/pre-web/     Earlier source backup
docs/                Lab brief and reference documents
lib/                 Flutter app and exercise source
  exercises/         Standalone widget exercises
test/                Flutter tests
web/                 Flutter web host files
```
