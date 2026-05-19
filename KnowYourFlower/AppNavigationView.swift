//
//  AppNavigationView.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 09/02/26.
//
import SwiftUI

public struct AppNavigation: View {
    
    @EnvironmentObject var coordinator: AppCoordinator

    public init() {}

    public var body: some View {
        Group {
            switch coordinator.root {
            case .home:
                HomeView()
            case .tab:
                TabBarView(viewModel: coordinator.mapViewModel)
            case .phases:
                PhaseView()
            case .tutorial:
                TutorialView()
            }
            
        }
    }
}
