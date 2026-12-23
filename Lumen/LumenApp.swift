//
//  LumenApp.swift
//  Lumen
//
//  Created by Riley Koo on 12/8/26.
//

import SwiftUI
import LumenKit

@main
struct LumenApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .lumen(.supabase(
                    url: URL(string: Constants.url)!,
                    apiKey: Constants.key
                ))
        }
    }
}
