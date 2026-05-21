//
//  ContentView.swift
//  TestindSwiftData
//
//  Created by Antony on 21.05.26.
//

import SwiftUI
import SwiftData

struct User: Identifiable{
    var name: String
    let id = UUID()
}

struct ContentView: View {
    @Query(sort: \Todo.createdAt)
    private var todos: [Todo]
    @Environment(\.modelContext)
    private var context
    
    @State private var searchText = ""
    
    var filteredTodos: [Todo]{
        if searchText.isEmpty{
            return todos
        }
        
        return todos.filter{
            $0.title.localizedCaseInsensitiveContains(searchText)
        }
    }
    @State var showSheet = false
    var body: some View {
        
        NavigationStack {
            VStack(spacing: 20) {
                List{
                    ForEach(filteredTodos) { todo in
                        Text(todo.title)
                    }
                    .onDelete(perform: deleteTask)
                }
                .searchable(text: $searchText)
                .navigationTitle("Users")
                .toolbarTitleDisplayMode(.inline) // or .large
                .toolbar{
                    ToolbarItem{
                        Button("Add item", systemImage: "plus"){
                            showSheet = true
                        }
                    }
                }
                .sheet(isPresented: $showSheet){
                    VStack (spacing: 20){
                        Text("Full version comes soon")
                            .font(.system(size: 18, weight: .bold))
                        Button("Add generic item"){
                            let todo = Todo(title: "New generic todo")
                            context.insert(todo)
                            showSheet = false
                        }
                        .buttonStyle(.borderedProminent)
                        .controlSize(.large)
                    }
                    .presentationDetents([.height(200)])
                }
            }
        }
    }
    func deleteTask(at offsets: IndexSet) {
        for index in offsets {
            let todo = todos[index]
            context.delete(todo)
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(PreviewData.previewContainer)
}
#Preview("Sheet"){
   ContentView(showSheet: true)
}
