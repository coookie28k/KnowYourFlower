//
//  CardFront.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 24/02/26.
//
import SwiftUI

struct CardFront: View {
    let card: CardModel
    
    var body: some View {
        ZStack{
            Color(UIColor.systemBackground)
            Image(card.paintingName)
            Image("CardEgde")
                .resizable()
                .scaledToFit()
                .ignoresSafeArea()
        }
        
        .frame(width: 285, height: 415)
        .background(Color(.secondarySystemBackground))
        .cornerRadius(25)
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.primary.opacity(0.6), lineWidth: 4)
                .blur(radius: 10)
                .offset(x: -2, y: -2)
                .mask(RoundedRectangle(cornerRadius: 25))
        )
    }
}

#Preview {
    CardFront(card: CardStore.shared.allCards.first!)
}
