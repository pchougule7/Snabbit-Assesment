//
//  LoginViewModel.swift
//  snabbit_Assesment
//
//  Created by Prajyot Prakash Chougule on 05/03/26.
//

import Foundation
import SwiftUI
import Combine
import FirebaseAuth


class LoginViewModel: ObservableObject {
    @Published var userName: String = ""
    @Published var password: String = ""
    @Published var isChecked = false
    @Published var isLoading = false
    @Published var errorMessage: String? = nil
    
    init(userName: String, password: String) {
        self.userName = userName
        self.password = password
    }
     var canSubmit: Bool {
        return !userName.isEmpty && password.count >= 6
    }
    
    func loginAction() {
        guard canSubmit else { return }
        isLoading = true
        errorMessage = nil
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            self.isLoading = false
            
            if self.userName.lowercased() == "admin" {
                print("Login Success!")
                NavigationStack {
                    NavigationLink("next screen") {
                        QuestionaryScreen(viewModel: QuestionaryViewModel())
                    }
                }
            } else {
                self.errorMessage = "User not found or incorrect password."
            }
        }
    }
}
