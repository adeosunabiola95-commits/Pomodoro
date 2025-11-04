# Pomodoro App

A simple, elegant Pomodoro timer app built with SwiftUI for iOS 17+ and macOS 14+.

## Features

- **25-minute work sessions** - Focus on the work that matters
- **5-minute breaks** - Take short breaks to recharge
- **Clean, native interface** - Uses SwiftUI with iOS 17 design elements
- **Cross-platform** - Works on both iPhone and Mac
- **Visual progress indicator** - Circular progress ring shows time remaining
- **Simple controls** - Start, pause, reset, and break buttons

## Requirements

- **iOS**: iOS 17.0 or later
- **macOS**: macOS 14.0 or later
- **Xcode**: Xcode 15.0 or later

## How to Build

1. Open `PomodoroApp.xcodeproj` in Xcode
2. Select your target device or simulator:
   - For iOS: Choose iPhone or iPad simulator
   - For macOS: Choose "My Mac"
3. Press `Cmd + R` to build and run

## Usage

1. **Start a work session**: Tap "Start Work Session" to begin a 25-minute focus timer
2. **Pause/Resume**: Tap "Pause" to pause the timer, then "Resume" to continue
3. **Take a break**: Tap "Break" to start a 5-minute break timer
4. **Reset**: Tap "Reset" to stop and reset the timer

## Architecture

- `PomodoroAppApp.swift` - App entry point
- `ContentView.swift` - Main UI with timer display and controls
- `PomodoroTimer.swift` - Timer logic and state management using `@Observable`

## Design

The app uses native SwiftUI elements including:
- Circular progress indicators
- SF Symbols for icons
- System fonts with rounded design
- Gradient colors (red for work, green for breaks)
- Platform-adaptive layouts

## License

MIT
