//
//  TutorialView.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 26/02/26.
//

import SwiftUI

struct TutorialView: View {
    @EnvironmentObject var coordinator: AppCoordinator
    
    var body: some View {
        ZStack{
            TabBarView(viewModel: coordinator.mapViewModel)
            
            TutorialOverlayContainer()
        }
        .onAppear {
            coordinator.registerWelcomeStep()
        }

    }
}
