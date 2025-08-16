//
//  ContentView.swift
//  Task2
//
//  Created by Giorgi Amiranashvili on 16.08.25.
//

import SwiftUI

struct ContentView: View {
    @State private var isOn = false

    var body: some View {
        VStack(spacing: 25) {
            Toggle("Show Greeting", isOn: $isOn)
                .toggleStyle(BoxToggleStyle())
            ZStack {
                if isOn {
                    Text("Hello, SwiftUI!")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.purple)
                        .transition(.slide)
                }
            }
            .frame(height: 50)
        }
        .animation(.easeInOut, value: isOn)
        .padding()
    }
}

struct BoxToggleStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        HStack {
            configuration.label
                .font(.title2)
            Spacer()
            ZStack {
                RoundedRectangle(cornerRadius: 6)
                    .fill(Color.gray.opacity(0.2))
                    .frame(width: 40, height: 40)
                if configuration.isOn {
                    Image(systemName: "swiftdata")
                        .resizable()
                        .scaledToFit()
                        .foregroundColor(.orange)
                        .frame(width: 27, height: 27)
                        .cornerRadius(6)
                        .transition(.scale)
                }
            }
            .onTapGesture {
                withAnimation {
                    configuration.isOn.toggle()
                }
            }
        }
    }
}


#Preview {
    ContentView()
}
