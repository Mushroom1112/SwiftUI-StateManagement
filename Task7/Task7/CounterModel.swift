//
//  CounterModel.swift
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
