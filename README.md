[English](README.md) | [فارسی](README.fa.md)

# Instagram Clone (Moodinger)

A dark-themed Instagram clone UI built with Flutter and Dart. It covers the full front-end flow from splash and authentication screens to the home feed, explore grid, post creation layout, activity tabs, user profile, and account switching.

![Flutter](https://img.shields.io/badge/Flutter-3.50.0-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-%5E3.12.0-0175C2?logo=dart&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green.svg)

## Demo

<p align="center">
  <img src="assets/screenshots/app_demo.gif" alt="App walkthrough demo" width="260" />
</p>

## Screenshots

### Onboarding and Authentication

| Launcher Icon | Splash Screen | Sign Up | Login |
| :---: | :---: | :---: | :---: |
| <img src="assets/screenshots/application_logo.png" alt="Launcher Icon" width="200" /> | <img src="assets/screenshots/splash_screen.png" alt="Splash Screen" width="200" /> | <img src="assets/screenshots/signup_screen.png" alt="Sign Up Screen" width="200" /> | <img src="assets/screenshots/login_screen.png" alt="Login Screen" width="200" /> |

### Feed, Sharing, Explore, and Post Creation

| Home Feed | Share Bottom Sheet | Search & Explore | Add Content |
| :---: | :---: | :---: | :---: |
| <img src="assets/screenshots/home_screen.png" alt="Home Feed" width="200" /> | <img src="assets/screenshots/share_bottomsheet.png" alt="Share Bottom Sheet" width="200" /> | <img src="assets/screenshots/search_screen.png" alt="Search Screen" width="200" /> | <img src="assets/screenshots/add_content_screen.png" alt="Add Content Screen" width="200" /> |

### Activity and Account Switching

| Activity (Following) | Activity (You) | Switch Account |
| :---: | :---: | :---: |
| <img src="assets/screenshots/activity_screen_following.png" alt="Activity Following Tab" width="200" /> | <img src="assets/screenshots/activity_screen_you.png" alt="Activity You Tab" width="200" /> | <img src="assets/screenshots/switch_account_screen.png" alt="Switch Account Screen" width="200" /> |

### User Profile

| Profile Header | Posts Tab | Bookmarks Tab |
| :---: | :---: | :---: |
| <img src="assets/screenshots/user_profile_screen.png" alt="User Profile Screen" width="200" /> | <img src="assets/screenshots/user_profile_screen_posts.png" alt="Profile Posts Tab" width="200" /> | <img src="assets/screenshots/user_profile_screen_bookmarks.png" alt="Profile Bookmarks Tab" width="200" /> |

## Key Features

- **Startup & Auth Flow:** Launches on a patterned splash screen that redirects after 2 seconds to Sign Up, with smooth switching between Sign Up and Login before entering the main app and clearing the auth back stack.
- **Validated Registration & Login Forms:** Built with Flutter's `Form`, `GlobalKey<FormState>`, and a reusable `CustomTextFormField`. Sign Up validates full name, username format, email, password length, password confirmation, and terms agreement, with password visibility toggles and input whitespace sanitization.
- **Home Feed & Stories:** Horizontal stories list styled with rounded dotted borders, paired with feed cards featuring blurred action overlays (`BackdropFilter`) for likes, comments, sharing, and bookmarks.
- **Draggable Share Sheet:** Tapping the share icon opens a blurred `DraggableScrollableSheet` with a search bar, 4-column recipient grid, and send button.
- **Explore & Search Grid:** Search bar with scan action, horizontal filter chips, and an asymmetric quilted photo grid using `SliverQuiltedGridDelegate`.
- **Add Content Screen:** Media picker layout showing a large selected preview, a 3-column gallery grid, and a bottom Draft / Gallery / Take bar.
- **Activity Feed:** Tabbed view (`Following` and `You`) grouped by `New`, `Today`, and `This week`, rendering different trailing widgets (`Follow`, `Message`, or post thumbnail) based on `ActivityStatus`.
- **User Profile:** Collapsible `SliverAppBar` cover image, user bio and stats, Follow and Message buttons, story highlights strip, and pinned Posts and Bookmarks tabs backed by a `NestedScrollView`.
- **Account Switcher:** Long-pressing the profile icon in the bottom navigation bar opens a blurred account switching screen where you can confirm the current profile or jump to `LoginScreen`.

## Tech Stack & Architecture

The project uses a straightforward screen-first structure without external state management libraries. Local UI state (bottom navigation index, tabs, form validation, and password visibility) is handled with `StatefulWidget`, `IndexedStack`, `TabController`, and `DefaultTabController`. Colors live in a single constants file, and form inputs share `CustomTextFormField`.

### Directory Structure

```text
lib/
├── main.dart
├── constants/
│   └── constants.dart
├── model/
│   └── enums/
│       └── activity_type_enum.dart
├── screens/
│   ├── splash_screen.dart
│   ├── sign_up_screen.dart
│   ├── login_screen.dart
│   ├── main_screen.dart
│   ├── home_screen.dart
│   ├── share_bottomsheet.dart
│   ├── search_screen.dart
│   ├── add_content_screen.dart
│   ├── activity_screen.dart
│   ├── user_profile_screen.dart
│   └── switch_account_screen.dart
└── widgets/
    └── custom_text_form_field.dart
```

### Main Packages

| Package | Purpose |
| :--- | :--- |
| `material_ui` | Material Design widgets and theming (`^1.11.0`) |
| `flutter_staggered_grid_view` | Quilted photo grids in Search and User Profile (`^0.7.0`) |
| `dotted_border` | Rounded dashed borders around story avatars (`^3.1.0`) |
| `cupertino_icons` | Cupertino icon set (`^1.0.8`) |
| `flutter_lints` | Static analysis lint rules (`^6.0.0`, dev) |

### Typography

Bundled fonts declared in `pubspec.yaml` include the **Gilroy** family (`GR`, `GM`, `GB`, `GEB`, `GH`) for English UI text and **Shabnam Medium** (`SM`) for Persian profile and bio text.

## Getting Started

### Prerequisites

- Flutter SDK `3.50.0` installed and on your `PATH`
- Dart SDK `^3.12.0`
- An Android emulator, iOS simulator, or connected physical device

### Installation & Running

1. Clone the repository:

```bash
git clone https://github.com/mehrshadkhv/Instagram-Clone.git
cd Instagram-Clone
```

2. Install dependencies:

```bash
flutter pub get
```

3. Run the application:

```bash
flutter run
```

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.
