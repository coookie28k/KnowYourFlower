//
//  CardView.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 24/02/26.
//

import SwiftUI

struct CardView: View {
    @ObservedObject var viewModel: CardViewModel
    var isFlipped: Bool
    var scale: CGFloat
    
    init(card: CardModel, isFlipped: Bool = false, scale: CGFloat = 1.0) {
        self.viewModel = CardViewModel(card: card)
        self.isFlipped = isFlipped
        self.scale = scale
    }
    
    var body: some View {
        ZStack {
            if isFlipped {
                CardBack(card: viewModel.card)
            } else {
                CardFront(card: viewModel.card)
            }
        }
        .frame(width: 285, height: 415)
        .scaleEffect(scale)
        .rotation3DEffect(
            .degrees(isFlipped ? 180 : 0),
            axis: (x: 0, y: 1, z: 0),
            anchor: .center,
            anchorZ: 0,
            perspective: 0.1
        )
        
    }
}

