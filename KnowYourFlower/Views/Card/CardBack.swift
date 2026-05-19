//
//  CardBack.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 09/02/26.
//

import SwiftUI

struct CardBack: View {
    let card: CardModel
    
    var body: some View {
        ZStack {
            Color(UIColor.systemBackground)
            Image("CardBackEdge")
            
            VStack(alignment: .leading, spacing: 8) {
                VStack(spacing: 4) {
                    Text(card.scientificName)
                        .font(.system(size: 12, weight: .light).italic())
                        .multilineTextAlignment(.center)
                    
                    Text(card.commonName)
                        .font(.system(size: 23, weight: .bold, design: .serif))
                        .multilineTextAlignment(.center)
                }
                .frame(maxWidth: .infinity)

                VStack(alignment: .leading, spacing: 8) {
                    HStack(spacing: 2) {
                        Text("Origin:").font(.system(size: 11, design: .serif))
                        Text(card.origin).font(.system(size: 11, design: .serif))
                    }
                    
                    if let status = card.conservationStatus {
                        HStack(spacing: 6){
                            Text("Conservation Status:").font(.system(size: 11, design: .serif))
                            ConservationStatusView(status: status)
                        } .frame(height: 11)
                    }
                    
                    HStack(spacing: 2){
                        Text("Toxicity:").font(.system(size: 11, design: .serif))
                        Text(card.toxicity).font(.system(size: 11, design: .serif))
                    }
                    
                    Text("Distribution: \(card.distribution)")
                        .font(.system(size: 11, design: .serif))
                        .fixedSize(horizontal: false, vertical: true)
                                  
                    HStack(spacing: 2){
                        Text("Lifespan:").font(.system(size: 11, design: .serif))
                        Text(card.lifespan).font(.system(size: 11, design: .serif))
                    }
                }
                .padding(8)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(sectionBackground)
                .cornerRadius(12)
                .overlay(sectionBorder) 

                VStack(alignment: .leading, spacing: 8){
                    Text("Environmental Impact: \(card.environmentalImpact)").font(.system(size: 11, design: .serif))
                        .fixedSize(horizontal: false, vertical: true)
                    
                    HStack(spacing: 8){
                        VStack(alignment: .leading, spacing: 4){
                            Text("Filtering: ").font(.system(size: 10, design: .serif))
                            Text("Resilience: ").font(.system(size: 10, design: .serif))
                            Text("Pollination: ").font(.system(size: 10, design: .serif))
                        }
                        VStack(alignment: .leading, spacing: 14) {
                            LevelIndicator(value: card.filteringLevel, color: .blue)
                            LevelIndicator(value: card.resilienceLevel, color: .orange)
                            LevelIndicator(value: card.pollinationLevel, color: .yellow)
                        }
                    }
                }
                .padding(8)
                .background(sectionBackground)
                .cornerRadius(12)
                .overlay(sectionBorder)
                
                VStack(alignment: .leading, spacing: 6) {
                    Text("Uses: \(card.uses)").font(.system(size: 11, design: .serif))
                    
                    Text("Fun Fact: \(card.funFact)").font(.system(size: 11, design: .serif))
                }
                .padding(8)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(sectionBackground)
                .cornerRadius(12)
                .overlay(sectionBorder)
            }
            .padding(20)
            .frame(width: 285, height: 415)
            .cornerRadius(25)
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color.primary.opacity(0.6), lineWidth: 4)
                    .blur(radius: 10)
                    .offset(x: -2, y: -2)
                    .mask(RoundedRectangle(cornerRadius: 25))
            )
            .rotation3DEffect(.degrees(180), axis: (x: 0, y: 1, z: 0))
        } .cornerRadius(25)
    }
    
    private var sectionBackground: AnyShapeStyle {
        if card.selectedColor == .colorful {
            return AnyShapeStyle(
                LinearGradient(
                    colors: [.red.opacity(0.3), .blue.opacity(0.3), .yellow.opacity(0.3)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
        } else {
            return AnyShapeStyle(card.selectedColor.colorValue.opacity(0.3))
        }
    }
    
    private var sectionBorder: some View {
        RoundedRectangle(cornerRadius: 12)
            .stroke(LinearGradient(
                colors: [.primary.opacity(0.4), .clear],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
                )
                , lineWidth: 0.5
            )
    }

}

#Preview {
    CardBack(card: CardStore.shared.allCards[6])
        .rotation3DEffect(.degrees(180), axis: (x: 0, y: 1, z: 0))
        //.scaleEffect(2.5)
}


