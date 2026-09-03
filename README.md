# Movie App – Profile & Edit Profile Screens

A Flutter UI implementation of a movie app's profile flow: a profile screen with a watch-list / history tab bar, and an edit-profile screen with an avatar picker bottom sheet.

Built as a UI practice task during the Route Academy Flutter diploma. No backend; all data is static.

## Screens

- **Profile** – avatar, name, wish-list and history counters, `TabBar` + `TabBarView` for Watch List / History, navigation to Edit Profile
- **Edit Profile** – name and phone fields, avatar picker in a bottom sheet (9 avatar options with selection state), reset-password / delete-account / update-data actions

<!-- Add screenshots here:
| Profile | Edit Profile | Avatar picker |
|---|---|---|
| ![](screenshots/profile.png) | ![](screenshots/edit.png) | ![](screenshots/avatar.png) |
-->

## Project structure

```
lib/
├── app_assets/
│   ├── app_color.dart     # colour palette
│   └── app_images.dart    # asset paths
├── profile_screen.dart
├── edit_profile.dart
└── main.dart              # named routes
```

## Run

```bash
git clone https://github.com/MostafaAkram-off/movie_profile_screen.git
cd movie_profile_screen
flutter pub get
flutter run
```
