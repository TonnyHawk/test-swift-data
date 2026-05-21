//
//  TestindSwiftDataApp.swift
//  TestindSwiftData
//
//  Created by Antony on 21.05.26.
//

import SwiftUI
import SwiftData

@main
struct TestindSwiftDataApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Todo.self)
    }
}


