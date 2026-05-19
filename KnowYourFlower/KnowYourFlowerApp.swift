//
//  KnowYourFlowerApp.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 05/03/26.
//

import SwiftUI

@main
struct MyApp: App {
    @StateObject private var coordinator = AppCoordinator(root: .home)
    var body: some Scene {
        WindowGroup {
            AppNavigation()
                .environmentObject(coordinator)
        }
    }
}
