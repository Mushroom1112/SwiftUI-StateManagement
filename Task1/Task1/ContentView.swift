//
//  ContentView.swift
//  Task1
//
//  Created by Giorgi Amiranashvili on 16.08.25.
//

import SwiftUI

struct ContentView: View {
    @State private var counter: Int = 0
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Value: \(counter)")
                .font(Font.system(size: 24, weight: .bold))
                .foregroundStyle(.white)
                .padding()
                .background(Color.purple)
                .clipShape(RoundedRectangle(cornerRadius: 8))
    
            Button {
                counter += 1
            } label: {
                Image(systemName: "plus.rectangle.fill")
                    .resizable()
                    .frame(width: 60, height: 50)
            }
        }
    }
}

#Preview {
    ContentView()
}
