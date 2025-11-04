//
//  PomodoroTimer.swift
//  PomodoroApp
//
//  Created on 2025-11-04.
//

import Foundation
import SwiftUI

enum TimerState {
    case work
    case shortBreak
    case stopped
}

@Observable
class PomodoroTimer {
    var timeRemaining: Int = 25 * 60  // 25 minutes in seconds
    var isRunning: Bool = false
    var timerState: TimerState = .stopped

    private var timer: Timer?
    private let workDuration = 25 * 60  // 25 minutes
    private let breakDuration = 5 * 60  // 5 minutes

    var displayTime: String {
        let minutes = timeRemaining / 60
        let seconds = timeRemaining % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }

    var progressPercentage: Double {
        let totalTime = timerState == .work ? workDuration : breakDuration
        return Double(timeRemaining) / Double(totalTime)
    }

    func startWork() {
        timerState = .work
        timeRemaining = workDuration
        start()
    }

    func startBreak() {
        timerState = .shortBreak
        timeRemaining = breakDuration
        start()
    }

    func start() {
        guard !isRunning else { return }
        isRunning = true

        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            guard let self = self else { return }

            if self.timeRemaining > 0 {
                self.timeRemaining -= 1
            } else {
                self.stop()
                self.sendNotification()
            }
        }
    }

    func pause() {
        isRunning = false
        timer?.invalidate()
        timer = nil
    }

    func stop() {
        pause()
        timerState = .stopped
        timeRemaining = workDuration
    }

    func reset() {
        stop()
    }

    private func sendNotification() {
        // Notification when timer completes
        #if os(iOS)
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.success)
        #endif
    }
}
