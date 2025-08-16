//
//  ContentView.swift
//  Task3
//
//  Created by Giorgi Amiranashvili on 16.08.25.
//

import SwiftUI

struct ParentView: View {
    @State private var toggleState: Bool = false
    
    var body: some View {
        VStack(spacing: 25) {
            ChildToggleView(isOn: $toggleState)
            if toggleState {
                Text("Good vibes only 💜")
                    .font(.title3).bold()
                    .foregroundStyle(.purple)
            } else {
                Color.clear.frame(height: 30)
            }
        }
    }
}

struct ChildToggleView: View {
    @Binding var isOn: Bool
    
    var body: some View {
        Toggle("", isOn: $isOn)
            .toggleStyle(CustomSwitchToggleStyle())
    }
}

struct CustomSwitchToggleStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        VStack {
            Text(configuration.isOn ? "🟢 ON" : "🔴 OFF")
                .font(Font.system(size: 40, weight: .bold))
                .foregroundStyle(configuration.isOn ? .green : .red)
                .padding()
                .background(configuration.isOn ? .green.opacity(0.2) : .red.opacity(0.2))
                .clipShape(RoundedRectangle(cornerRadius: 20))
        }
        .onTapGesture {
            withAnimation {
                configuration.isOn.toggle()
            }
        }
    }
}

#Preview {
    ParentView()
}
