# Matchiva — Traditional World Culture Explorer

> **Platform:** Android (Flutter / Material 3)  
> **Latest Release:** `v1.0.0` — `apk/matchiva.apk` (`49.1 MB`)  
> **Status:** Completed

---

## Overview

**Matchiva** is a mobile-friendly Flutter application designed to make learning about global cultures, heritage, and sustainable traditions engaging and interactive. Users can explore **20 country profiles plus an International (Global) profile**, inspect **food, clothing, festivals, and traditions** with country flags and custom illustrations, and reinforce their knowledge through **interactive matching games, tiered quizzes, daily challenges, and achievement badges** — all persisted locally on the device.

---

## Features

- **Animated Splash Screen:** Smooth **Matchiva** launch animation with gradient backdrop, globe emblem, and staggered title reveal.
- **Home Dashboard:** Custom cultural hero banner (`matchiva_hero.jpg`), **Culture Highlights** carousel (`culture_highlights.jpg`), and quick-access navigation cards.
- **Country & International Culture Profiles:** 21 profiles across Asia, Europe, Africa, the Americas, Oceania, and Global — each showing country flags (`🇮🇳`, `🇯🇵`, `🇲🇽`, etc.), region badges, and key traditions.
- **Search & Category Filters:** Instant search bar with clear/reset actions, region filter chips, and topic category filters (`Rooftop`, `Cistern`, `Garden / Pit`, `Community`).
- **Culture Detail View:** Dedicated cards for **Food**, **Clothing**, **Festivals**, and **Traditions** for every country.
- **Interactive Culture Match Game:** 4 game modes (**Traditions**, **Festivals**, **Food**, **Clothing**) with live scoring (`+100`, `+25` streak bonus, `-10` mismatch), inline feedback banner, progress bar, and accuracy summary.
- **Multiple-Choice Culture Quiz:** 3 difficulty levels (**Easy**, **Medium**, **Hard**) with **5 questions each** (15 total), instant answer explanations, and a dedicated **Quiz Results** screen.
- **Daily Culture Challenge:** Date-based daily question awarding `+50 XP` saved directly to local progress.
- **Badges, Rewards & Local Persistence:** Achievement badges screen with XP tracking and `shared_preferences` storage for quiz high scores, match game stats, and explored countries.
- **Profile & Statistics Screen:** Displays explorer level, total XP, match rounds, best scores, countries explored, badges earned, and a reset option.

---

## End Users

- **Students & Learners** exploring global geography, history, festivals, cuisines, and traditional attire.
- **Educators & Families** looking for a fun, visual, offline-ready quiz and matching game.
- **Culture & Heritage Enthusiasts** interested in traditional architecture, clothing, and worldwide conservation practices.
- **Casual Mobile Users** who enjoy bite-sized daily challenges, streaks, and XP rewards.

---

## Technical Flow

```mermaid
flowchart TD
    A["App Launch (main.dart)"] --> B["SplashScreen (2.2s Animation)"]
    B --> C["Main Shell (app.dart - 5-Tab NavigationBar)"]

    C --> D["Home (DashboardScreen)"]
    C --> E["Countries (CountryProfilesScreen)"]
    C --> F["Match (CultureMatchGameScreen)"]
    C --> G["Quiz (CultureQuizScreen)"]
    C --> H["Profile (ProfileStatsScreen)"]

    D --> I["DailyChallengeScreen (+50 XP)"]
    E --> J["Search + Region & Topic Filters"]
    J --> K["CountryDetailScreen (Food, Clothing, Festivals, Traditions)"]

    F --> L["4 Modes: Traditions / Festivals / Food / Clothing"]
    L --> M["Score, Streak Bonus & Feedback Banner"]

    G --> N["Difficulty: Easy / Medium / Hard (5 Qs each)"]
    N --> O["QuizResultScreen (Score & Accuracy %)"]

    I --> P["ProgressService (shared_preferences)"]
    M --> P
    O --> P
    P --> H
    P --> Q["AchievementsScreen (Badges & XP)"]
```

---

## Tech Stack

| Layer | Technology |
|---|---|
| **Framework & Language** | Flutter 3.50.4, Dart 3.14.4 |
| **UI System** | Material 3 (`material_ui`), Light/Dark system theming |
| **Local Storage** | `shared_preferences` (`ProgressService`, `StorageService`) |
| **Build Output** | Android Release APK (`apk/matchiva.apk`) |

---

## Build & Install

```powershell
cd Source-Code
flutter pub get
flutter analyze
flutter build apk --release
```

Install on a connected Android device:

```powershell
adb install -r apk/matchiva.apk
```
