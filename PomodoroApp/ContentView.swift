//
//  ContentView.swift
//  PomodoroApp
//
//  Created on 2025-11-04.
//

import SwiftUI

struct ContentView: View {
    @State private var pomodoroTimer = PomodoroTimer()

    var body: some View {
        VStack(spacing: 30) {
            // Title
            Text("Pomodoro Timer")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(.top, 40)

            Spacer()

            // Timer State Indicator
            HStack(spacing: 12) {
                Circle()
                    .fill(pomodoroTimer.timerState == .work ? Color.red :
                          pomodoroTimer.timerState == .shortBreak ? Color.green : Color.gray)
                    .frame(width: 12, height: 12)

                Text(stateText)
                    .font(.title3)
                    .fontWeight(.medium)
                    .foregroundStyle(.secondary)
            }
            .padding(.top, 20)

            // Circular Progress Timer
            ZStack {
                // Background circle
                Circle()
                    .stroke(Color.gray.opacity(0.2), lineWidth: 20)
                    .frame(width: 280, height: 280)

                // Progress circle
                Circle()
                    .trim(from: 0, to: pomodoroTimer.progressPercentage)
                    .stroke(
                        pomodoroTimer.timerState == .work ?
                            Color.red.gradient :
                            pomodoroTimer.timerState == .shortBreak ?
                            Color.green.gradient : Color.gray.gradient,
                        style: StrokeStyle(lineWidth: 20, lineCap: .round)
                    )
                    .frame(width: 280, height: 280)
                    .rotationEffect(.degrees(-90))
                    .animation(.easeInOut, value: pomodoroTimer.progressPercentage)

                // Timer display
                VStack(spacing: 8) {
                    Text(pomodoroTimer.displayTime)
                        .font(.system(size: 64, weight: .thin, design: .rounded))
                        .monospacedDigit()

                    if pomodoroTimer.isRunning {
                        HStack(spacing: 4) {
                            Circle()
                                .fill(Color.primary)
                                .frame(width: 6, height: 6)
                                .opacity(0.6)

                            Text("Focus time")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }
            .padding(.vertical, 30)

            Spacer()

            // Control Buttons
            VStack(spacing: 16) {
                // Primary Action Button
                Button(action: primaryAction) {
                    Text(primaryButtonText)
                        .font(.title3)
                        .fontWeight(.semibold)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(primaryButtonColor.gradient)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                }
                .buttonStyle(.plain)

                // Secondary Actions
                HStack(spacing: 12) {
                    // Start Break Button
                    Button(action: {
                        pomodoroTimer.startBreak()
                    }) {
                        Label("Break", systemImage: "cup.and.saucer.fill")
                            .font(.callout)
                            .fontWeight(.medium)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                            .background(Color.green.opacity(0.15))
                            .foregroundStyle(Color.green)
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                    .buttonStyle(.plain)
                    .disabled(pomodoroTimer.isRunning)

                    // Reset Button
                    Button(action: {
                        pomodoroTimer.reset()
                    }) {
                        Label("Reset", systemImage: "arrow.counterclockwise")
                            .font(.callout)
                            .fontWeight(.medium)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                            .background(Color.gray.opacity(0.15))
                            .foregroundStyle(Color.primary)
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 32)
            .padding(.bottom, 40)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        #if os(macOS)
        .frame(minWidth: 400, minHeight: 600)
        #endif
    }

    private var stateText: String {
        switch pomodoroTimer.timerState {
        case .work:
            return "Work Session"
        case .shortBreak:
            return "Break Time"
        case .stopped:
            return "Ready to Focus"
        }
    }

    private var primaryButtonText: String {
        if pomodoroTimer.isRunning {
            return "Pause"
        } else if pomodoroTimer.timerState == .stopped {
            return "Start Work Session"
        } else {
            return "Resume"
        }
    }

    private var primaryButtonColor: Color {
        if pomodoroTimer.isRunning {
            return .orange
        } else {
            return pomodoroTimer.timerState == .work ? .red : .green
        }
    }

    private func primaryAction() {
        if pomodoroTimer.isRunning {
            pomodoroTimer.pause()
        } else if pomodoroTimer.timerState == .stopped {
            pomodoroTimer.startWork()
        } else {
            pomodoroTimer.start()
        }
    }
}

#Preview {
    ContentView()
}
