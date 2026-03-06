//
//  TimellineView.swift
//  snabbit_Assesment
//
//  Created by Prajyot Prakash Chougule on 06/03/26.
//

import Foundation
import SwiftUI

enum TimelineState {
    case completed
    case active
    case upcoming
}

struct TimelineView: View {
    var success: Bool
    var body: some View {
            VStack(alignment: .leading) {
            TimelineRow(title: "Login",
                        state: .completed,
                        showLine: false)
            
            TimelineRow(title: "Lunch in Progress",
                        state: success == true ? .completed : .active,
                        showLine: true)
            
            TimelineRow(title: "Logout",
                        state: .upcoming,
                        showLine: true).onTapGesture {
                UserDefaults.standard.set(false, forKey: "isLoggedIn")
            }
        }
    }
}

struct TimelineRow: View {
    
    let title: String
    let state: TimelineState
    let showLine: Bool
    
    var body: some View {
        VStack(alignment: .leading) {
            if showLine {
                Rectangle()
                    .fill(lineColor)
                    .frame(width: 2, height: 60)
                    .padding(.leading, 18)
                    .padding(.top, -10)
                    .padding(.bottom, -12)
            }
            HStack(spacing: 16) {
                ZStack {
                    
                    Circle()
                        .fill(circleColor)
                        .frame(width: 36, height: 36)
                    
                    if state == .completed {
                        Image(systemName: "checkmark")
                            .foregroundColor(.white)
                    }
                    
                    if state == .upcoming {
                        Circle()
                            .stroke(Color.gray.opacity(0.5),
                                    lineWidth: 2)
                            .frame(width: 36, height: 36)
                    }
                    
                    
                }
                Text(title)
                    .font(.title3)
                    .foregroundColor(.gray)
            }
            
        }
        
        
        
        Spacer()
    }
    
    var circleColor: Color {
        switch state {
        case .completed: return .green
        case .active: return .orange
        case .upcoming: return .clear
        }
    }
    
    var lineColor: Color {
        switch state {
        case .completed: return .green
        case .active: return .orange
        default: return Color.gray.opacity(0.4)
        }
    }
}
