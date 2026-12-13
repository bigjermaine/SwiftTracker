# SwiftTracker

A reusable, privacy-first spending and habit tracker built with SwiftUI.

Log categories, amounts, and dates on device. Review transactions, track yearly budget progress, and explore trends with native Charts — no ads, no account required.

## Features

- Fast entry logging (category / merchant, amount, date)
- Transaction history with sort and swipe-to-delete
- Yearly budget ring and progress
- Native Charts trend view
- Optional daily local reminders
- On-device Core Data storage

## Requirements

- Xcode 16+ (tested with Xcode 27 / iOS 26 SDK)
- iOS 18.0+

## Quick Start

```bash
git clone https://github.com/bigjermaine/SwiftTracker.git
cd SwiftTracker
open SwiftTracker.xcodeproj
```

Build and run (⌘R), complete onboarding, then log your first entry.

## Architecture

```
SwiftTracker/
  SwiftTrackerApp.swift      # App entry
  ContentView.swift          # Onboarding gate
  Model/                     # Sort options & input types
  ViewModels/                # Core Data tracker manager
  Views/                     # Tabs: Home, Transactions, Charts, Settings
  Managers/                  # Haptics, notifications, Core Data model
  Extension/                 # Formatting helpers & constants
```

## Privacy

Data stays on device by default. Notifications are local only.
