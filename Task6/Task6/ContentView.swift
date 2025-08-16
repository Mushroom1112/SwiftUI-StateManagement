//
//  ContentView.swift
//  Task6
//
//  Created by Giorgi Amiranashvili on 16.08.25.
//

import SwiftUI

struct ContentView: View {
    @State private var settings: [SettingItem] = [
        SettingItem(name: "Notifications", isOn: true),
        SettingItem(name: "Dark Mode", isOn: false),
        SettingItem(name: "Location Services", isOn: true),
        SettingItem(name: "Background Refresh", isOn: false)
    ]
    
    var body: some View {
        List($settings) { $setting in
            Toggle(setting.name, isOn: $setting.isOn)
        }
    }
}

#Preview {
    ContentView()
}
