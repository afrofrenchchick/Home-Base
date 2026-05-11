import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            DashboardView()
                .tabItem { Label("Dashboard", systemImage: "house") }

            TaskListView()
                .tabItem { Label("All Tasks", systemImage: "checklist") }

            SettingsView()
                .tabItem { Label("Settings", systemImage: "gear") }
        }
    }
}
