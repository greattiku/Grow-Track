# 🧠 Grow Track

Grow Track is a Flutter-based productivity and gamification app that helps users build positive habits, stay consistent, and get rewarded for progress.
It combines habit tracking, gamification, and achievement rewards using a points-based system that motivates users to take action daily.

# 🌟 Key Features
-🗓️ Habit Tracking

-Create, edit, and delete custom habits.

# Two habit types:

-Action Tasks — simple daily check-ins.

-Measured Tasks — track progress numerically (e.g., “Drink 8 glasses of water”).

Daily and weekly performance tracking.

# 🏆 Gamification System

-Earn points for completing habits.

-Unlock badges for streaks.

-Achieve milestones based on total accumulated points.

-All progress recorded in the GameLog history.

# -🎯 Streaks & Rewards

-Consecutive daily completions increase streaks.

-Streaks reset if days are missed.

-Higher streaks = better badge tiers and rewards.

# 🧩 Offline Persistence (Hive Database)

-Stores all progress locally using Hive (lightweight NoSQL database).

-Auto-loads saved progress on app startup.

# 🧪 Testing & Reliability

-Unit-tested with flutter_test and mockito.

-Includes repository mocking and controller logic verification.

# ⚙️ Tech Stack
Layer	Technology	Description
-Authenication for user management
-Frontend	Flutter (Dart)	Beautiful cross-platform UI
-State Management	GetX	Reactive controllers and navigation
-Database	Hive	Lightweight local storage
-Testing	flutter_test	Automated unit & widget tests
-Architecture	MVVM + Repository Pattern	Clean separation of concerns

🧭 App Architecture Overview
lib/
├── Gamification/
│   ├── game_controller.dart     # Handles logic for points, badges, milestones
│   ├── game_repository.dart     # Handles data persistence using Hive
│   ├── game_model.dart          # GameModel class – totalPoints, longestStreak
│   ├── game_badge.dart          # Badge model and logic
│   ├── game_log.dart            # Tracks all activity history
│   └── milestone.dart           # Milestone model and logic
│
├── Habits/
│   ├── habit_controller.dart    # Manages user habits
│   ├── habit_model.dart         # Defines habit structure (action/measured)
│   └── habit_log.dart           # Logs daily progress
│
├── utils/
│   ├── app_images.dart          # App assets and icons
│   ├── constants.dart           # Reward points, thresholds, etc.
│   └── extensions.dart          # Reusable helpers
│
└── main.dart                    # Entry point with GetX bindings

🚀 Getting Started
1️⃣ Prerequisites

Flutter SDK ≥ 3.0

Dart ≥ 3.0

Android Studio / VS Code


🧪 Running Tests

The project includes unit tests for game logic and repository functionality.

flutter test


Example output:

🎯 Total points changed: 0 — checking achievements...
✅ All 21 tests passed!

🧰 Example Tests Included
Test Type	Description
GameController Test	Ensures loading data from repository works
Achievements Test	Confirms badges and milestones unlock properly
Logs Test	Verifies game history entries are stored correctly
Repository Test	Mocks Hive and ensures data persistence works
🏅 Points, Badges & Milestones System
Action	Reward
Complete a daily habit	+10 points
Reach 14-day streak	Unlock Silver Badge
Reach 30-day streak	Unlock Gold Badge
Reach 250 total points	Explorer Milestone
Reach 1000 total points	Adventurer Milestone
Reach 5000 total points	Guardian Milestone

All these are configurable inside your GameController.

💾 Data Storage

All user progress (habits, streaks, points, badges, milestones, and logs) is saved locally using Hive Boxes:

Hive Box	Data Stored
gameBox	GameModel, points, streaks
logBox	Game logs history
habitBox	User’s created habits
badgeBox	Badges and unlock state
📸 UI Showcase (optional — add screenshots)
Screen	Description
🏠 Home	Overview of habits and streaks
🏆 Achievements	Shows badges & milestones
📊 Stats	Daily and weekly progress
⚙️ Settings	Manage app preferences



🧱 Future Roadmap

 Add Firebase sync for cloud backup

 Add leaderboard and social sharing

 Add AI habit suggestions and insights


🧠 Developer Notes

Tests use mock repositories (FakeGameRepository) to isolate logic from Hive.

Uses GetX lifecycle hooks (onInit, onClose) for automatic load/save.

Designed with modularity for easy future integration with blockchain or AI recommendation systems.


# Grow Track — Push Notifications & Backend Authentication (Expanded)


A full backend authentication system (email/password,  JWT, password reset)

🔔 Push Notifications (Client + Server)
Overview

Push notifications keep users engaged: reminders, streak warnings, milestone unlocks, system announcements. Recommended approach:

Use Firebase Cloud Messaging (FCM) for production push delivery.

Use flutter_local_notifications for showing custom local notifications and for handling notifications while app is foregrounded.


For local reminders (offline), set an in-app scheduler that uses flutter_local_notifications to schedule on-device reminders.

Notification payload patterns

Notification (shows immediately): notification.title, notification.body.

Security & privacy notes

Respect iOS and Android background limitations and user permission choices.

# 🔐 Backend Authentication (Comprehensive)
Goals

Secure, standard authentication for mobile clients:

Full Name, Email & password sign-up & sign-in

Password reset via email

Access token rotation (JWT).

✅ Testing & QA
Unit tests

Controller logic (GameController): verify points, streaks, unlock logic, and calls to repository.

Mock repository (in-memory).

Authentication flows:

Register → login → refresh → logout

Push:

Device token registration endpoint.

User flows: Signup → create habit → claim daily for several days → unlock badge, verify notification and log history.


👩‍💻 Recommended Server Architecture / Services

Auth service: handles user accounts, tokens, password reset.

Notification service: scheduling & sending push via FCM.


📄 License

This project is licensed under the MIT License.

💬 Authors

👤 Ginikanwa Soludo-Okoli
Flutter Developer | AI & Blockchain Enthusiast
📧 [ginikanwasoludo@gmail.com]
🔗 [https://github.com/greattiku/]


👤 Ngozi Phillip 
Flutter Developer 
📧 [NanceeyNgo@gmail.com]
🔗 [https://github.com/nanceeyngo/]