# ![Oraurus](assets/text.png)

**Oraurus** is a Flutter-based digital wellbeing app designed to help you stay focused and reduce distractions from unproductive apps and websites.

Combined with a focus timer and gamification elements like XP, streaks, and an evolving T-Rex pet, Oraurus turns building focus habits into a fun and motivating experience.

<p align="center"><img src="assets/illustrations/babydino-greeting.png" width="200" alt="Baby Dino Greeting"></p>

## Purpose

Help users build consistent focus habits in an interactive, low-stress way — not just by blocking distractions, but by providing positive reinforcement through character progression and achievements.

## Features

- **🧘 Focus Timer & Pomodoro** — Full focus sessions or Pomodoro cycles (focus → short break → long break → done). Distraction blocking activates automatically during sessions.
- **🚫 App & Website Blocklist** — Block apps or websites from a curated preset library (Games, Social Media, Streaming, Shopping, etc.). Custom URLs can be added manually.
- **🔇 Soundscapes** — Choose background audio (Rain, Cafe, White Noise, Forest) to create an ideal focus environment.
- **🎯 Daily Goal** — Set a daily focus duration target. Maintain consecutive-day streaks to unlock special badges.
- **🎮 XP & Leveling** — Earn XP for every minute of focus. Level up and track your progress.
- **🦖 T-Rex Companion** — A virtual pet that evolves as you level up: Egg → Baby Dino → Teen Rex → Alpha Rex.
- **🏆 Badges** — Unlock achievements like *First Focus*, *Consistency King*, *Focus Master*, *Pomodoro Master*, *Goal Crusher*, *Rex Pro*, and *Unstoppable*.
- **📊 Stats & History** — View total focus time, sessions per day, level, XP, streaks, and earned badges.
- **🔒 PIN Protection** — Lock app settings with a PIN to prevent changes during moments of weakness.
- **🎨 Countdown Style** — Choose your preferred timer display: Classic, Flip, Digital, or Minimal.
- **📱 Android Permissions** — Guided setup for Usage Stats, Overlay, and Battery Optimization permissions for reliable app blocking on Android.
- **⚡ Haptic Feedback** — Vibration alerts for phase changes and the final 10-second countdown (Android).

## Screens

| Screen | Description |
|--------|-------------|
| **Home** | Today's session summary, daily goal progress, and quick-start focus |
| **Focus Session** | Main timer, mode/soundscape/countdown style settings, and session summary |
| **Blocklist** | List of blocked apps/websites with curated category presets |
| **Stats** | Daily focus charts, level & XP, streaks, and badge collection |
| **Profile** | Avatar, level, display name, and PIN settings |

## Tech Stack

| Stack | Detail |
|-------|--------|
| Framework | Flutter (Dart) |
| State Management | Riverpod |
| Audio | audioplayers |
| Haptic | Vibes (Android) |
| Storage | SharedPreferences |

## Getting Started

```bash
flutter pub get
flutter run
```

Web build:

```bash
flutter build web --no-tree-shake-icons
python3 -m http.server 8080 --directory build/web
```

---

<p align="center">
  <img src="assets/illustrations/egg.png" width="48" alt="Egg">
  &nbsp;
  <img src="assets/illustrations/babydino-greeting.png" width="64" alt="Baby Dino">
  &nbsp;
  <img src="assets/illustrations/teen-rex.png" width="80" alt="Teen Rex">
  &nbsp;
  <img src="assets/illustrations/alpha-rex.png" width="96" alt="Alpha Rex">
</p>
