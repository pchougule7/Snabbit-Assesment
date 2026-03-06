//
//  snabbit_AssesmentApp.swift
//  snabbit_Assesment
//
//  Created by Prajyot Prakash Chougule on 05/03/26.
//

import SwiftUI

@main
struct snabbit_AssesmentApp: App {
    var body: some Scene {
        WindowGroup {
            let isLoggedIn = UserDefaults.standard.bool(forKey: "isLoggedIn")
            if isLoggedIn {
               QuestionaryScreen(viewModel: QuestionaryViewModel())
            } else {
                ContentView(viewModel: LoginViewModel(userName: "", password: ""))
            }
        }
    }
}
