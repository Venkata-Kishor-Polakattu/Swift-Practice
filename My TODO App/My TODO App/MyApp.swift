import SwiftUI
import SwiftData

@main struct MY_UI_TODO_APP: App {
    
    var sharedModelContainer : ModelContainer = {
        let schema = Schema([Task.self])
        
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        
        do {
            return try ModelContainer(for: schema, configurations:[modelConfiguration] )
        }catch{
            fatalError("Couldn't create model container")
        }
    }()
    var body: some Scene {
        WindowGroup {
            //ContentView()
            NavigationStack{
                ListView()
            }
        }
        .modelContainer(sharedModelContainer)
    }
}
