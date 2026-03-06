//
//  BreakCardView.swift
//  snabbit_Assesment
//
//  Created by Prajyot Prakash Chougule on 06/03/26.
//

import Foundation
import SwiftUI

struct BreakCardView: View {
    
    @ObservedObject var viewModel: BreakTimerViewModel
    @State private var showingConfirmation = false
    
    let blueBg = Color(red: 48/255, green: 87/255, blue: 216/255)
    
    var body: some View {
        
        VStack(spacing: 25) {
            
            Text("We value your hard work!\nTake this time to relax")
                .multilineTextAlignment(.center)
                .foregroundColor(.white)
                .font(.headline)
            
            ZStack {
                
                Circle()
                    .stroke(Color.white.opacity(0.3), lineWidth: 20)
                    .frame(width: 220)
                
                Circle()
                    .trim(from: 0, to: viewModel.progress)
                    .stroke(Color.white,
                            style: StrokeStyle(lineWidth: 20,
                                               lineCap: .round))
                    .rotationEffect(.degrees(-90))
                    .animation(.linear(duration: 1), value: viewModel.progress)
                    .frame(width: 220)
                
                VStack {
                    Text(viewModel.formattedTime)
                        .font(.system(size: 40, weight: .bold))
                        .foregroundColor(.white)
                    
                    Text("Break")
                        .foregroundColor(.white.opacity(0.9))
                }
            }
            
            Divider().background(Color.white.opacity(0.4))
            
            Text("Break ends at \(viewModel.endTimeText)")
                .foregroundColor(.white)
                .font(.headline)
            
            Button {
                showingConfirmation = true
            } label: {
                Text("End my break")
                    .bold()
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.red)
                    .cornerRadius(10)
            }
            .actionSheet(isPresented: $showingConfirmation) {
                            ActionSheet(
                                title: Text(""),
                                message: Text("Are you sure you want to end your break now? Take this time to recharge before your next task."),
                                buttons: [
                                    .default(Text("Continue")) {
                                        viewModel.breakEnded = false
                                    },
                                    .default(Text("End now")) {
                                        viewModel.breakEnded = true
                                    }
                                ]
                            )
                        }
        }
        .padding()
        .background(
            LinearGradient(
                stops: [
                    .init(color: .purple, location: 0.0),
                    .init(color: blueBg, location: 0.30)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .cornerRadius(16)
    }
}
