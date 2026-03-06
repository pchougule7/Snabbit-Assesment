//
//  ContentView.swift
//  snabbit_Assesment
//
//  Created by Prajyot Prakash Chougule on 05/03/26.
//

import SwiftUI
import FirebaseAuth
import Firebase

struct ContentView: View {
    @StateObject var viewModel: LoginViewModel
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading) {
                LoginSection(viewModel: viewModel)
                ReferralToggle()
                Spacer()
                ContinueButton(viewModel: viewModel)
            }
            .padding()
        }.onAppear(){
            Task {
                FirebaseApp.configure()
            }
        }
    }
    
    struct ReferralToggle: View {
        @State private var isChecked = false
        let primaryColor = Color(red: 37/255, green: 13/255, blue: 82/255)
        var body: some View {
            HStack {
                Button(action: {
                    isChecked.toggle()
                }) {
                    Image(systemName: isChecked ? "checkmark.circle.fill" : "circle")
                        .resizable()
                        .frame(width: 30, height: 30)
                        .foregroundColor(isChecked ? primaryColor : .gray)
                }
                Text("I have a referral code (optional)")
            }
        }
    }
    struct LoginSection: View {
        @ObservedObject var viewModel: LoginViewModel
        var body: some View {
            Text("Login or Sign up to continue")
                .font(.title3)
            Spacer()
                .frame(height: 32)
            TextField("Enter your username", text: $viewModel.userName)
                .textFieldStyle(.roundedBorder)
                .autocapitalization(.none)
                .font(.body)
            
            TextField("Enter password", text: $viewModel.password)
                .textFieldStyle(.roundedBorder)
                .font(.body)
            Spacer()
                .frame(height: 32)
        }
    }
    struct ContinueButton: View {
        let primaryColor = Color(red: 37/255, green: 13/255, blue: 82/255)
        @ObservedObject var viewModel: LoginViewModel
        @State private var shouldNavigate = false
        
        var body: some View {
            VStack {
                Text(attributedText).foregroundStyle(.gray)
                                Button(action: {
                                    shouldNavigate = true
                                    UserDefaults.standard.set(true, forKey: "isLoggedIn")
                }) {
                    Text("Continue")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                }
                .background(viewModel.canSubmit ? primaryColor : .gray)
                .disabled(viewModel.canSubmit == false)
                .cornerRadius(10)

                NavigationLink(destination: QuestionaryScreen(viewModel: QuestionaryViewModel()),
                               isActive: $shouldNavigate) {
                    EmptyView()
                }
            }
        }
    }

    
        func loginAction() {
            print("Logging in with: \($viewModel.userName)")
            //viewModel.loginAction()
            
            NavigationLink(destination: QuestionaryScreen(viewModel: QuestionaryViewModel()),
                           isActive: .constant(true)) {
                            EmptyView()
                        }
        }
  
}

var attributedText: AttributedString {
    var text = AttributedString("By clicking, I accept the Terms of Use & Privacy Policy")
    
    // Find the range of the specific text you want to link
    if let range = text.range(of: "Terms of Use") {
        // Add the 'link' attribute with a URL
        text[range].link = URL(string: "https://www.google.com")
        // Optionally, add other attributes like color
        text[range].foregroundColor = .gray
        text[range].underlineStyle = .single
    }
    if let range = text.range(of: "Privacy Policy") {
        // Add the 'link' attribute with a URL
        text[range].link = URL(string: "https://www.google.com")
        // Optionally, add other attributes like color
        text[range].foregroundColor = .gray
        text[range].underlineStyle = .single
    }
    
    return text
}

#Preview {
    ContentView(viewModel: .init(userName: "userName", password: "Password"))
}
