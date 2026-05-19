//
//  CollectionViewModel.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 11/02/26.
//

import SwiftUI
import Combine

@MainActor
class CollectionViewModel: ObservableObject {
    var allCards: [CardModel] {
        CardStore.shared.allCards
    }
    @Published var selectedSort: SortOption = .recent
    
    var sortedDiscoveredPlants: [CardModel] {
            let discovered = allCards.filter { $0.discovered }
            
            switch selectedSort {
            case .recent:
                return discovered.sorted { $0.additionDate > $1.additionDate }
            case .name:
                return discovered.sorted { $0.commonName < $1.commonName }
            case .quantity:
                return discovered.sorted { $0.quantity > $1.quantity }
            default:
                return discovered.sorted { $0.commonName < $1.commonName }
            }
        }
    
}
