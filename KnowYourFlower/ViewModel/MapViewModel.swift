//
//  MapViewModel.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 17/02/26.
//

import SwiftUI
import SceneKit
import Observation
import Combine

public class MapViewModel: ObservableObject {
    @Published var selectedPlant: PlantModel?
    @Published var selectedCard: CardModel?
    @Published var showScanner = false
    @Published var showClickedCardView = false
    
    @MainActor func selectPlant(named name: String) {
        guard let plant = PlantStore.shared.allPlants.first(where: { $0.scientificName == name }) else { return }
        
        self.selectedPlant = plant
        
        guard let card = CardStore.shared.allCards.first(where: { $0.scientificName == name }) else { return }
        self.selectedCard = card
        
        
        if card.discovered {
            showClickedCardView = true
        } else {
            showScanner = true
            
        }
    }
    @MainActor func getPosition(for name: String) -> SCNVector3 {
        guard let plant = PlantStore.shared.allPlants.first(where: { $0.scientificName == name }) else {
            return SCNVector3(0, 0, 0)
        }
        return SCNVector3(Float(plant.coordinateX),
                         Float(plant.coordinateY),
                         Float(plant.coordinateZ))
    }
    
    func backToMap() {
        showScanner = false
        showClickedCardView = false
        selectedPlant = nil
        selectedCard = nil
    }
    
}
