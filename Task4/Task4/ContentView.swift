//
//  ContentView.swift
//  Task4
//
//  Created by Giorgi Amiranashvili on 16.08.25.
//

import SwiftUI

struct ContentView: View {
    @State private var profile = UserProfile()
    
    var body: some View {
        VStack(spacing: 20) {
            TextField("Enter name", text: $profile.name)
                .textFieldStyle(.roundedBorder)
                .padding(.horizontal)
            
            TextField("Enter email", text: $profile.email)
                .textFieldStyle(.roundedBorder)
                .padding(.horizontal)
            
            Divider().padding(.vertical, 10)

            VStack(spacing: 8) {
                Text("👤 Name: \(profile.name)")
                Text("📧 Email: \(profile.email)")
                    .foregroundStyle(.secondary)
            }
            .font(.headline)
            Spacer()
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
