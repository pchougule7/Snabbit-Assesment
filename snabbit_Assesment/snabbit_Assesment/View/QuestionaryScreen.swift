//
//  QuestionaryScreen.swift
//  snabbit_Assesment
//
//  Created by Prajyot Prakash Chougule on 05/03/26.
//

import Foundation
import SwiftUI

struct CheckListItem: Identifiable {
    let id = UUID()
    let title: String
    var isChecked: Bool = false
}

struct QuestionaryScreen: View {
    let primaryColor = Color(red: 37/255, green: 13/255, blue: 82/255)
    
    @StateObject var viewModel: QuestionaryViewModel
    @State private var selectedTasks: Set<String> = []
    @State private var hasSmartphone: Bool?
    @State private var usedGoogleMaps: Bool?
    @State private var phoneforJob: Bool?
    @State private var day = "28"
    @State private var month = "05"
    @State private var year = "1992"
    private var isEnabled: Bool {
        completionProgress == 1.0
    }
    @State private var items: [CheckListItem] = [
        CheckListItem(title: "Cutting Vegitables"),
        CheckListItem(title: "Mopping"),
        CheckListItem(title: "Laundry"),
        CheckListItem(title: "None of the Above"),
        CheckListItem(title: "sweeping"),
        CheckListItem(title: "Cleaning bathRooms"),
        CheckListItem(title: "washing Dishes")
    ]
    
    let tasks = ["Cutting vegetables", "Sweeping", "Mopping", "Cleaning bathrooms", "Laundry", "Washing dishes"]
    var completionProgress: Double {
           var completedSteps = 0.0
           let totalSteps = 5.0
           
           if !selectedTasks.isEmpty { completedSteps += 1 }
           if hasSmartphone != nil { completedSteps += 1 }
           if usedGoogleMaps != nil { completedSteps += 1 }
            if hasSmartphone == false, phoneforJob != nil { completedSteps += 1 } else { completedSteps += 1 }
        
           if !day.isEmpty && !month.isEmpty && year.count == 4 { completedSteps += 1 }
           return completedSteps / totalSteps
       }
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading) {
                    ProgressView(value: completionProgress)
                        .progressViewStyle(LinearProgressViewStyle(tint: primaryColor))
                        .frame(height: 4)
                        .padding(.top, 10)
                    Spacer()
                        .frame(height: 32)
                    Text("Skills")
                        .font(.title3)
                    Text("Tell us a bit more about skills")
                        .font(.caption)
                    Spacer()
                        .frame(height: 32)
                    Text("How many of these tasks have you done before? \n (select all that apply)")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                    VStack(alignment: .leading, spacing: 15) {
                        // Grid for tasks
                        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 15) {
                            ForEach(tasks, id: \.self) { task in
                                makeCheckMarkBody(title: task, isOn: selectedTasks.contains(task))
                            }
                        }
                        makeCheckMarkBody(title: "None of the above", isOn: selectedTasks.contains("None of the above"))
                        Spacer()
                            .frame(height: 16)
                        RadioQuestion(question: "Do you have your own smartphone?", selection: $hasSmartphone)
                        Spacer()
                            .frame(height: 16)
                        if hasSmartphone == false {
                            RadioQuestion(question: "will you be able to get a phone for the job ?", selection: $phoneforJob)
                            Spacer()
                                .frame(height: 16)
                        }
                        RadioQuestion(question: "Have you ever used google maps?", selection: $usedGoogleMaps)
                        Spacer()
                            .frame(height: 16)
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Date of birth")
                                .font(.subheadline)
                                .fontWeight(.semibold)
                            
                            HStack(spacing: 15) {
                                DateDisplayView(text: $day, width: 70)
                                DateDisplayView(text: $month, width: 70)
                                DateDisplayView(text: $year, width: 100)
                            }
                        }
                        
                        Spacer()
                            .frame(height: 16)
                        ContinueButton(isEnabled: .constant(isEnabled))
                        Spacer()
                    }
                }
                .padding()
            }
        }
    }
    
    func makeCheckMarkBody(title: String, isOn: Bool) -> some View {
        return Button {
            toggleTask(title) // This triggers the state change
        } label: {
            HStack {
                Image(systemName: isOn ? "checkmark.square.fill" : "square")
                    .foregroundColor(isOn ? primaryColor : .secondary)
                Text(title)
                    .font(.caption2)
                    .foregroundColor(.primary) // Keep text color readable
            }
            .frame(maxWidth: .infinity, alignment: .leading) // Makes the whole area tappable
        }
        .buttonStyle(.plain) // Prevents the button from turning blue/gray when tapped
    }
    
    private func toggleTask(_ task: String) {
        if selectedTasks.contains(task) {
            selectedTasks.remove(task)
        } else {
            selectedTasks.insert(task)
        }
    }
}
struct RadioQuestion: View {
    let question: String
    @Binding var selection: Bool?
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(question)
                .font(.subheadline)
                .fontWeight(.semibold)
            HStack(spacing: 30) {
                RadioButton(title: "Yes", isSelected: selection == true) { selection = true }
                RadioButton(title: "No", isSelected: selection == false) { selection = false }
            }
        }
    }
}
struct RadioButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    let primaryColor = Color(red: 37/255, green: 13/255, blue: 82/255)
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                ZStack {
                    Circle()
                        .stroke(Color.gray.opacity(0.5), lineWidth: 1)
                        .frame(width: 24, height: 24)
                    
                    if isSelected {
                        Circle()
                            .fill(primaryColor)
                            .frame(width: 24, height: 24)
                        Image(systemName: "checkmark")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(.white)
                    }
                }
                Text(title)
                    .font(.caption2)
                    .foregroundColor(.black)
            }
        }
    }
}
struct DateDisplayView: View {
    @Binding var text: String
    var width: CGFloat
    
    var body: some View {
        TextField("", text: $text)
            .multilineTextAlignment(.center)
            .frame(width: width, height: 50)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
            )
    }
}

struct ContinueButton: View {
    @Binding var isEnabled: Bool
    let primaryColor = Color(red: 37/255, green: 13/255, blue: 82/255)
    @State private var shouldNavigate = false // 1. Add state
    
    var body: some View {
        VStack {
            Text(attributedText).foregroundStyle(.gray)
            
            Button(action: {
                // Perform login logic here
                shouldNavigate = true // 2. Trigger navigation
            }) {
                Text("Continue")
                    .font(.headline)
                    .foregroundColor( .white)
                    .frame(maxWidth: .infinity)
                    .padding()
            }
            .background(isEnabled ? primaryColor : .gray)
            .disabled(isEnabled == false)
            .cornerRadius(10)
            
            // 3. Place the Hidden NavigationLink here
            NavigationLink(destination: BreakView(),
                           isActive: $shouldNavigate) {
                EmptyView()
            }
        }
    }
}
