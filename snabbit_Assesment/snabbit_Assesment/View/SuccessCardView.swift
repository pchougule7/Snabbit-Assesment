//
//  SuccessCardView.swift
//  snabbit_Assesment
//
//  Created by Prajyot Prakash Chougule on 06/03/26.
//

import Foundation
import SwiftUI

struct SuccessCardView: View {
    let blueBg = Color(red: 48/255, green: 87/255, blue: 216/255)

    var body: some View {
        VStack(spacing: 30) {
            // Animated Checkmark Circle
            ZStack {
                Circle()
                    .fill(Color.white.opacity(0.15))
                    .frame(width: 130, height: 130)
                Circle()
                    .fill(Color.white.opacity(0.3))
                    .frame(width: 100, height: 100)
                Circle()
                    .fill(.white)
                    .frame(width: 70, height: 70)
                Image(systemName: "checkmark")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(Color(red: 100/255, green: 65/255, blue: 215/255))
            }
            .padding(.top, 20)
            
            Text("Hope you are feeling refreshed and\nready to start working again")
                .font(.title3)
                .foregroundStyle(.white)
                .multilineTextAlignment(.center)
                .lineSpacing(4)
            Spacer()
                .frame(height: 16)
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
