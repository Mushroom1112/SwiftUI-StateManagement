//
//  ContentView.swift
//  Task5
//
//  Created by Giorgi Amiranashvili on 16.08.25.
//

import SwiftUI

struct ContentView: View {
    @State private var formModel = FormModel()
    
    var body: some View {
        VStack(spacing: 20) {
            TextField("Enter username", text: $formModel.userName)
                .textFieldStyle(.roundedBorder)
                .padding(.horizontal)
            
            Button("Submit") {
                print("Button Tapped")
            }
            .disabled(formModel.userName.isEmpty)
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
