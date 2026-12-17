import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var items: [Item]
    @State private var item = ""
    @State private var showInvalidAlert = false
    @State private var errorMessage: String = ""
    @State private var weight = ""
    @State private var mfg_date : Date = .now
    let designations = ["Developer", "QA", "Manager", "CTO", "CEO"]
    @State private var designationSelected = "Developer"

    var body: some View {
        NavigationSplitView {
            Form{
                Section("Item Info"){
                    TextField("Name", text: $item)
                    
                    Picker("Designation", selection: $designationSelected){
                        ForEach(designations, id: \.self){ option in
                            Text(option).tag(option)
                        }
                    }
                    .pickerStyle(.wheel)
                    
                    //DatePicker("manufactured Date", selection: $mfg_date)
                }
            }
            List {
                Grid(horizontalSpacing: 10){
                    GridRow{
                        Text("Employee")
                            .bold()
                            .frame(maxWidth: .infinity, alignment: .leading)
                        Text("Role")
                            .bold()
                            .frame(maxWidth: .infinity, alignment: .trailing)
                    }
                }
                ForEach(items) { item in
                    NavigationLink {
                        Text("Item at \(item.name)")
                        Text("Designation \(item.designation)")
                    } label: {
                        Text("\(item.name)")
                        Text(" - ")
                            .frame(maxWidth: .infinity, alignment: .trailing)
                        Text("\(item.designation)")
                            .frame(maxWidth: .infinity, alignment: .trailing)
                    }
                }
                .onDelete(perform: deleteItems)
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    EditButton()
                }
                ToolbarItem {
                    Button(action: addItem) {
                        Label("Add Item", systemImage: "add")
                    }
                }
            }
            .navigationTitle("Items List")
            .alert("Invalid Input", isPresented: $showInvalidAlert){
                Button("Ok", role: .cancel){}
            }message: {
                Text(errorMessage)
            }
        } detail: {
            Text("Select an item")
        }
    }

    private func addItem() {
        guard !item.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else{
            errorMessage = "Name cannot be empty"
            showInvalidAlert = true
            return
        }
        withAnimation {
            let newItem = Item(name: item, designation: designationSelected)
            modelContext.insert(newItem)
            item = ""
        }
    }

    private func deleteItems(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                modelContext.delete(items[index])
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}
