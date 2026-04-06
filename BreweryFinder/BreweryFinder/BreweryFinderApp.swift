//
//  BreweryFinderApp.swift
//  BreweryFinder
//
//  Created by Chester Davidson on 4/5/26.
//

import SwiftUI

@main
struct BreweryFinderApp: App {
    @StateObject var breweryViewModel = BreweryViewModel()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(BreweryViewModel())
        }
    }
}
