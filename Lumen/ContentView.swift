//
//  ContentView.swift
//  Lumen
//
//  Created by Riley Koo on 12/8/26.
//

import SwiftUI
import LumenKit

struct ContentView: View {
    var body: some View {
        TabView {
            NavigationStack {
                HomeView()
            }
            .tabItem { Label("Home", systemImage: "house") }

            NavigationStack {
                SettingsView()
            }
            .tabItem { Label("Settings", systemImage: "gear") }
        }
        .lumenConsentSheet()
    }
}

struct HomeView: View {
    var body: some View {
        List {
            NavigationLink("Open detail A") { DetailView(name: "A") }
            NavigationLink("Open detail B") { DetailView(name: "B") }
        }
        .navigationTitle("Home")
        .trackScreen("Home")
    }
}

struct DetailView: View {
    let name: String

    var body: some View {
        Text("Detail \(name)")
            .navigationTitle("Detail \(name)")
            .trackScreen("Detail")
    }
}

struct SettingsView: View {
    var body: some View {
        Form {
            LumenControlSections()
            NavigationLink("What's shared") { LumenEventList() }
            Text("ID: \(Lumen.shared.installID)")
                .font(.caption)
                .textSelection(.enabled)

//            Section("Privacy") {
//                Toggle("Share anonymous usage", isOn: Binding(
//                    get: { Lumen.shared.consent == .granted },
//                    set: { Lumen.shared.setConsent(granted: $0) }
//                ))
//                NavigationLink("What's shared") { LumenEventList() }
//            }
//            
//            Section("Debug") {
//                Button("Grant consent") { Lumen.shared.setConsent(granted: true) }
//                Button("Deny consent", role: .destructive) { Lumen.shared.setConsent(granted: false) }
//                Text("Consent: \(Lumen.shared.consent.rawValue)")
//                Text("ID: \(Lumen.shared.installID)")
//                    .font(.caption)
//                    .textSelection(.enabled)
//            }
        }
        .navigationTitle("Settings")
        .trackScreen("Settings")
    }
}
