//
//  DiscoverMainView.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 17/02/26.
//

import SwiftUI

struct DiscoverMainView: View {
    @EnvironmentObject var coordinator: AppCoordinator
    @ObservedObject var viewModel: MapViewModel
    
    var body: some View {
        NavigationStack {
            ZStack {
                MapView(viewModel: viewModel)
                    .ignoresSafeArea()
            }
            .navigationDestination(isPresented: $viewModel.showScanner) {
                if let plant = viewModel.selectedPlant, let card = viewModel.selectedCard {
                    ScannerView(plant: plant, card: card , viewModel: viewModel)
                        .onAppear {
                                if coordinator.currentTutorialStep == .welcomeDiscover {
                                    coordinator.nextTutorialStep()
                                }
                            }
                }
            }
            .onChange(of: viewModel.showClickedCardView) { oldValue, newValue in
                if newValue, let card = viewModel.selectedCard {
                    coordinator.goToCollectionAndShowCard(card)
                    viewModel.showClickedCardView = false
                    viewModel.selectedCard = nil
                }
            }
        }
    }
}
