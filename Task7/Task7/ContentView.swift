//
//  ContentView.swift
//  Task7
//
//  Created by Giorgi Amiranashvili on 16.08.25.
//

import SwiftUI
import Observation

@Observable
class CounterModel {
    var value: Int = 0
    
    func increment() {
        value += 1
    }
}

struct ContentView: View {
    @State private var counter = CounterModel()  
    
    var body: some View {
        TabView {
            FirstView(counter: counter)
                .tabItem {
                    Label("First", systemImage: "1.circle")
                }
            
            SecondView(counter: counter)
                .tabItem {
                    Label("Second", systemImage: "2.circle")
                }
        }
    }
}

struct FirstView: View {
    var counter: CounterModel
    
    var body: some View {
        VStack(spacing: 20) {
            Text("First View")
                .font(.title)
            Text("Counter: \(counter.value)")
                .font(.largeTitle)
            
            Button("Increment") {
                counter.increment()
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

struct SecondView: View {
    var counter: CounterModel
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Second View")
                .font(.title)
            Text("Counter: \(counter.value)")
                .font(.largeTitle)
            
            Button("Increment") {
                counter.increment()
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}


#Preview {
    ContentView()
}
