//
//  ClickedCardView.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 13/02/26.
//

import SwiftUI

struct ClickedCardView: View {
    @State var card: CardModel
    @State private var isFlipped = false
    @State private var dragAmount = CGSize.zero
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var coordinator: AppCoordinator
    
    var glowBackground: AnyShapeStyle {
        if card.selectedColor == .colorful {
            return AnyShapeStyle(
                LinearGradient(
                    colors: [.red.opacity(0.4), .blue.opacity(0.4), .yellow.opacity(0.4)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
        } else {
            return AnyShapeStyle(card.selectedColor.colorValue.opacity(0.4))
        }
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                ZStack {
                    CardView(card: card, isFlipped: isFlipped)
                        .animation(.spring(response: 0.6, dampingFraction: 0.7), value: isFlipped)
                        .rotation3DEffect(.degrees(Double(dragAmount.width / 10)), axis: (x: 0, y: 1, z: 0))
                        .rotation3DEffect(.degrees(Double(-dragAmount.height / 10)), axis: (x: 1, y: 0, z: 0))
                        .gesture(
                            DragGesture()
                                .onChanged { dragAmount = $0.translation }
                                .onEnded { _ in withAnimation(.spring()) { dragAmount = .zero } }
                        )
                        .onTapGesture { isFlipped.toggle() }
                        
                }
                .frame(height: 450)
                .padding(.top, 20)
                .background {
                        Circle()
                            .fill(glowBackground)
                            .frame(width: 350, height: 350)
                            .blur(radius: 60)
                            .offset(y: -10)
                    }
                .visualEffect { content, geometryProxy in
                    let minY = geometryProxy.frame(in: .scrollView).minY
                    let scale = minY < 0 ? max(0.9, 1.0 + (minY / 500)) : 1.0
                    return content.scaleEffect(scale)
                }

                VStack(alignment: .leading, spacing: 20) {
                    HStack(alignment: .firstTextBaseline) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(card.scientificName).font(.headline).italic().foregroundColor(.secondary)
                            Text(card.commonName).font(.system(.largeTitle, design: .serif).bold())
                        }
                        Spacer()
                        Text("x\(card.quantity)")
                            .font(.system(.title2).bold())
                            .padding(.horizontal, 12).padding(.vertical, 4)
                            .background(Color.secondary.opacity(0.1)).cornerRadius(10)
                    }
                    
                    HStack(spacing: 12) {
                        Text("Flower Colors: ")
                        HStack(spacing: 15) {
                            ForEach(card.availableColors) { color in
                                FlowerColorView(flowerColor: color)
                                    //.scaleEffect(card.selectedColor == color ? 1.2 : 1.0)
                                    .overlay(
                                        Circle()
                                            .stroke(Color.secondary.opacity(0.5), lineWidth: card.selectedColor == color ? 2 : 0)
                                            .padding(-4)
                                    )
                                    .onTapGesture {
                                        withAnimation(.spring()) {
                                            card.selectedColor = color
                                        }
                                    }
                            }
                        }
                    }
                    
                    HStack(spacing: 20) {
                        InfoBullet(icon: "mappin.and.ellipse", title: "Origin", value: card.origin)
                        InfoBullet(icon: "mappin.and.ellipse", title: "Distribution", value: card.distribution)
                        InfoBullet(icon: "hourglass", title: "Lifespan", value: card.lifespan)
                        
                    }
                    
                    Divider()
                    
                    HStack(spacing: 8) {
                        Text("Toxicity: \(card.toxicity)")
                            .font(.body)
                        
                        if card.toxicity != "Non-toxic" {
                            Image(systemName: "exclamationmark.triangle.fill")
                                .foregroundColor(.red)
                                .font(.caption)
                        }
                    }
                        
                    if let status = card.conservationStatus {
                        Text("Conservation Status: \(status.Name)")
                            .font(.body)
                    }
                    
                    VStack(alignment: .leading, spacing: 12) {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Enviromental Impact")
                                .font(.headline).foregroundColor(.green)
                            Text(card.environmentalImpact)
                                .font(.body).foregroundColor(.secondary)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                        Divider()
                        HStack(spacing: 8){
                            VStack(alignment: .leading, spacing: 8){
                                Text("Filtering: ").font(.callout)
                                Text("Resilience: ").font(.callout)
                                Text("Pollination: ").font(.callout)
                            }
                            VStack(alignment: .leading, spacing: 0){
                                VStack(alignment: .leading, spacing: 24) {
                                    LevelIndicator(value: card.filteringLevel, color: .blue)
                                    LevelIndicator(value: card.resilienceLevel, color: .orange)
                                    LevelIndicator(value: card.pollinationLevel, color: .yellow)
                                }
                            }
                        }
                        
                    }
                    .padding(15)
                    .background(Color.mint.opacity(0.05))
                    .cornerRadius(15)
                    
                    VStack(alignment: .leading, spacing: 12) {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Uses and Applications")
                                .font(.headline).foregroundColor(.pink)
                            Text(card.uses)
                                .font(.body).foregroundColor(.secondary)
                                .fixedSize(horizontal: false, vertical: true)
                        }

                        Divider()
                        VStack(alignment: .leading, spacing: 8) {
                            Label("Fun Fact", systemImage: "sparkles")
                                .font(.headline).foregroundColor(.orange)
                            Text(card.funFact)
                                .font(.body).foregroundColor(.secondary)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                    .padding(15)
                    .background(Color.yellow.opacity(0.05))
                    .cornerRadius(15)
                    
                    Spacer(minLength: 120)
                }
                .padding(25)
                .background(Color(.systemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 32, style: .continuous))
                .shadow(color: .black.opacity(0.05), radius: 10, x: 0, y: -5)
            }
        }
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button { dismiss() } label: {
                    Image(systemName: "xmark").font(.headline)
                }
            }
        }
        .ignoresSafeArea(edges: .bottom)
        .onAppear {
            if coordinator.currentTutorialStep == .tapAndDragCard {
                Task {
                    try? await Task.sleep(nanoseconds: 6_000_000_000)
                    
                    await MainActor.run {
                        if coordinator.currentTutorialStep == .tapAndDragCard {
                            coordinator.nextTutorialStep()
                        }
                    }
                    
//                    try? await Task.sleep(nanoseconds: 4_000_000_000)
//
//                    await MainActor.run {
//                        if coordinator.currentTutorialStep == .continueToExplore {
//                            coordinator.nextTutorialStep()
//                        }
//                    }
                }
            }
        } .onDisappear {
            if coordinator.currentTutorialStep == .continueToExplore {
                    coordinator.nextTutorialStep()
            }
        }
    }
}


#Preview {
    ClickedCardView(card: CardStore.shared.allCards.first!)
}
