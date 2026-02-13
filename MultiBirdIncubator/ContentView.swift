import SwiftUI

struct ContentView: View {
    @StateObject private var vm = IncubatorViewModel()
    
    var body: some View {
        VStack {
            TabView {
                MainScreen()
                    .tabItem { Label("Incubation", systemImage: "flame.fill") }
                
                SettingsScreen()
                    .tabItem { Label("Settings", systemImage: "gearshape") }
                
                TimersScreen()
                    .tabItem { Label("Timers", systemImage: "timer") }
                
                HistoryScreen()
                    .tabItem { Label("History", systemImage: "tray.full") }
                
                ChartsScreen()
                    .tabItem { Label("Charts", systemImage: "chart.line.uptrend.xyaxis") }
            }
            .accentColor(.orangeBtn)
            .environmentObject(vm)
        }
    }
}

#Preview {
    ContentView()
}
