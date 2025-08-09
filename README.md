# NewUp

NewUp is a Flutter app showcasing an interactive list of startups. Users can browse, vote on startups, and view them sorted by votes and ratings. The app also supports toggling between light, dark, and system theme modes for a customizable experience.

## Features

- **Startup Listing:** Browse a curated list of innovative startups with detailed info including title, tagline, description, rating, and votes.
- **Voting:** Users can upvote or remove their vote on any startup, with vote counts updating live.
- **Sorting:** Startups are sorted dynamically based on votes and ratings to highlight the most popular and highest-rated entries.
- **Theme Mode Toggle:** Switch between light, dark, and system theme modes effortlessly, with theme preferences saved persistently.
- **Persistent Storage:** Votes and theme settings are saved locally, preserving user preferences across app sessions.

## Getting Started

This project is a Flutter app demonstrating state management with Riverpod, persistent storage with SharedPreferences, and custom theming.


## How to Run

1. Clone this repository.
2. Run `flutter pub get` to install dependencies.
3. Use `flutter run` to start the app on your emulator or device.

## Dependencies

- [flutter_riverpod](https://pub.dev/packages/flutter_riverpod) for state management
- [shared_preferences](https://pub.dev/packages/shared_preferences) for persistent local storage