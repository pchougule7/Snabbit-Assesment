//
//  BreakTimerViewModel.swift
//  snabbit_Assesment
//
//  Created by Prajyot Prakash Chougule on 06/03/26.
//

import Foundation
import SwiftUI
import Combine

class BreakTimerViewModel: ObservableObject {
    
    @Published var remainingSeconds: Int
    @Published var progress: CGFloat = 1
    @Published var endTimeText: String = ""
    @Published var breakEnded: Bool = false
    
    private var totalSeconds: Int
    private var timer: Timer?
    
    init(breakMinutes: Int) {
        totalSeconds = breakMinutes * 60
        remainingSeconds = totalSeconds
        calculateEndTime(minutes: breakMinutes)
        startTimer()
    }
    
    func startTimer() {
        
        timer?.invalidate()
        
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            
            if self.remainingSeconds > 0 {
                self.remainingSeconds -= 1
                
                self.progress =  (CGFloat(self.remainingSeconds) /
                                CGFloat(self.totalSeconds))
                
                if (!self.breakEnded) {
                    self.breakEnded = self.progress == 0
                } else {
                    self.timer?.invalidate()
                }
            } else {
                self.timer?.invalidate()
            }
        }
    }
    
    func stopTimer() {
        timer?.invalidate()
    }
    
    var formattedTime: String {
        let minutes = remainingSeconds / 60
        let seconds = remainingSeconds % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
    
    private func calculateEndTime(minutes: Int) {
        
        let endDate = Date().addingTimeInterval(Double(minutes * 60))
        
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        
        endTimeText = formatter.string(from: endDate)
    }
    
    deinit {
        timer?.invalidate()
    }
}
