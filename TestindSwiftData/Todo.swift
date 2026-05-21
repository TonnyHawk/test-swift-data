//
//  Todo.swift
//  TestindSwiftData
//
//  Created by Antony on 21.05.26.
//

import SwiftData
import Foundation

@Model
class Todo: Identifiable{
    var title: String
    var isDone: Bool
    var createdAt: Date
    var id: UUID
    
    init(title: String){
        self.title = title
        self.isDone = false
        self.createdAt = Date()
        self.id = UUID()
    }
}

final class PreviewData {
    let container: ModelContainer

    init() {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        container = try! ModelContainer(for: Todo.self, configurations: config)

        let context = container.mainContext
        context.insert(Todo(title: "Buy groceries"))
        context.insert(Todo(title: "Go shopping"))
        context.insert(Todo(title: "Walk the dog"))
        context.insert(Todo(title: "Go out"))
    }

    static let shared = PreviewData()
    static var previewContainer: ModelContainer { shared.container }
}
