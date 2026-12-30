//
//  DemoProjectApp.swift
//  DemoProject
//
//  Created by Farrukh on 04/10/2026.
//

import SwiftUI

@main
struct DemoProjectApp: App {
    @State var likeManager = LikeManager()
    
    var body: some Scene {
        WindowGroup {
            TabView {
                HomeView()
                    .tabItem {
                        Label("Popular Movies", systemImage: "star.fill")
                    }
                
                SavedView()
                    
                    .tabItem {
                        Label("Likes", systemImage: "heart.fill")
                    }
            }
            .environment(likeManager)
           
        }
    }
}
