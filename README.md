# Student Profile Mobile Application

A professional Student Profile mobile app built with **Flutter and Dart** as **Task 01 (Week 1)** of the **Devixo Solutions App Development Internship Program**.

## Student

* **Name:** Muhammad Huzaifa
* **Domain:** App Development
* **University:** Kohat University of Science \& Technology (KUST)
* **Degree:** BS Computer Science (2022 - 2026)

## Features

* Splash screen with app logo, app name and student branding
* Home screen with profile photo, introduction and navigation options
* Student Profile section (personal and academic information)
* Skills section using cards with icons and levels (not a plain list)
* Education section (degree + DIT diploma)
* Projects section with 3 project cards, technologies and GitHub links
* Contact section with interactive email, phone, GitHub, LinkedIn and portfolio links
* Bottom Navigation Bar + pushed screens for Skills and Education
* Custom font (Poppins), consistent color scheme, cards and responsive layout with no overflow

## Technologies Used

* Flutter, Dart
* Android Studio / VS Code
* Git \& GitHub
* url\_launcher package (interactive links)

## Project Structure

```
lib/
  main.dart
  data/profile\_data.dart      <- all personal data in ONE place (edit here)
  theme/app\_theme.dart
  screens/ (splash, main, home, profile, skills, education, projects, contact)
  widgets/ (section\_title, info\_row, project\_card, contact\_tile)
assets/images/ (profile photo, app logo)
assets/fonts/ (Poppins family)
```

## Installation / Run Instructions

1. Make sure Flutter is installed and `flutter doctor` shows the Android toolchain.
2. Copy this project into your existing Flutter project folder (or clone this repository).
3. Run `flutter pub get`
4. Connect an Android phone (USB debugging ON) or start an emulator.
5. Run `flutter run`
6. To build the APK: `flutter build apk --release`
The APK is created at `build/app/outputs/flutter-apk/app-release.apk`

## Screenshots
<<<<<<< HEAD

| Splash | Home | Profile |
|---|---|---|
| <img src="screenshots/splash.png" width="220"> | <img src="screenshots/home.png" width="220"> | <img src="screenshots/profile.png" width="220"> |

| Skills | Education | Projects | Contact |
|---|---|---|---|
| <img src="screenshots/skills.png" width="220"> | <img src="screenshots/education.png" width="220"> | <img src="screenshots/projects.png" width="220"> | <img src="screenshots/contact.png" width="220"> |

=======
>>>>>>> 6ca40acd4e8b00029e036b35ac5082e5c28b6296
