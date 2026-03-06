//
//  BreakView.swift
//  snabbit_Assesment
//
//  Created by Prajyot Prakash Chougule on 06/03/26.
//


import SwiftUI

struct BreakView: View {
    @StateObject var viewModel = BreakTimerViewModel(breakMinutes: 3)
    var body: some View {
        
        VStack(spacing: 0) {
            
            HeaderView()
            
            ScrollView {
                VStack(spacing: 30) {
                    
                   if  viewModel.breakEnded {
                       SuccessCardView()
                       TimelineView(success: true)
                   } else {
                       BreakCardView(viewModel: viewModel)
                       TimelineView(success: false)
                   }
                    
                }
                .padding()
            }
            .background(Color(.systemGray6))
        }
        .ignoresSafeArea(edges: .top)
    }
}

struct HeaderView: View {
    let topBackgroundColor = Color(red: 49/255, green: 75/255, blue: 113/255)

    var body: some View {
                ZStack(alignment: .bottomLeading) {
            
            LinearGradient(
                colors: [topBackgroundColor.opacity(0.8), topBackgroundColor],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            
            VStack(alignment: .leading, spacing: 8) {
                
                HStack {
                    
                    Image(systemName: "line.3.horizontal")
                        .font(.title2)
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    Button("Help") {}
                        .padding(.horizontal,16)
                        .padding(.vertical,8)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color.white.opacity(0.7))
                        )
                        .foregroundColor(.white)
                    
                    Button(action: {}) {
                        Image(systemName: "cup.and.saucer")
                            .padding(10)
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color.white.opacity(0.7))
                            )
                    }
                    .foregroundColor(.white)
                }
                
                Text("Hi, \("user")!")
                    .foregroundColor(.white.opacity(0.9))
                
                Text("You are on break!")
                    .font(.title2)
                    .bold()
                    .foregroundColor(.white)
            }
            .padding()
        }
        .frame(height: 180)
    }
}
