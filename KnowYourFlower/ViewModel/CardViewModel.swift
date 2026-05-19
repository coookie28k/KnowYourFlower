//
//  CardViewModel.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 11/02/26.
//

import Foundation
import Combine

class CardViewModel: ObservableObject {
    @Published var card: CardModel
    
    init(card: CardModel) {
        self.card = card
    }
    
    func updateColor(to color: FlowerColor) {
        card.selectedColor = color
    }
    
    var displayName: String {
        return card.discovered ? card.commonName : "???"
    }
}
