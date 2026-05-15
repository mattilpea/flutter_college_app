# Flutter College App

A Flutter application that can run on mobile, desktop, and the web.

## Run Locally

Install dependencies:

```sh
flutter pub get
```

Run the app in Chrome:

```sh
flutter run -d chrome
```

## Build For Web

For local web builds:

```sh
flutter build web --release
```

## Deploy To GitHub Pages

This repository includes a GitHub Actions workflow at `.github/workflows/deploy.yml`.
Every push to the `main` branch builds the Flutter web app and publishes `build/web`
to GitHub Pages.

After pushing the repository to GitHub, enable Pages by choosing **GitHub Actions**
as the Pages source in the repository settings.
