//
//  DiscoveredFlowerView.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 13/02/26.
//

import SwiftUI

struct DiscoveredFlowerView: View {
    @EnvironmentObject var coordinator: AppCoordinator
    let card: CardModel
    let confidence: Double
    @ObservedObject var viewModel: MapViewModel
    @State private var buttonRotation: Double = 0
    
    var body: some View {
        VStack(spacing: 25) {
            Spacer()
            VStack(spacing: 8) {
                Text("NEW SPECIES FOUND")
                    .font(.callout)
                    .fontWeight(.black)
                    .kerning(2)
                    .foregroundColor(.accentColor)
                    .padding(.bottom, 8)
                
                Text(card.commonName)
                    .font(.system(.largeTitle, design: .serif))
                    .bold()
                    .multilineTextAlignment(.center)
                
                Group {
                    #if !targetEnvironment(simulator)
                    Text("Confidence: \(confidence * 100, specifier: "%.1f")%")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .transition(.identity)
                    #else
                    #endif
                }
                .transaction { transaction in
                    transaction.animation = nil
                } .frame(height: 20)
            }
            Image(card.plantData.imageName)
                .resizable()
                .scaledToFill()
                .frame(width: 250, height: 250)
                .clipShape(Circle())
                .overlay(Circle().stroke(
                    LinearGradient(colors: [.green, .accentColor], startPoint: .top, endPoint: .bottom),
                    lineWidth: 5))
                .shadow(color: .black.opacity(0.2), radius: 20, x: 0, y: 10)
            

            Text(card.scientificName)
                .font(.subheadline)
                .italic()
                .foregroundColor(.secondary)
            
            Spacer()
            
            NavigationLink(destination: DiscoveredCardView(card: card, viewModel: viewModel)) {
                Text("VIEW CARD")
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .frame(height: 60)
                    .background {
                        GeometryReader { geo in
                            ZStack {
                                AngularGradient(
                                    colors: [.accentColor, .cyan, .mint, .green, .accentColor],
                                    center: .center
                                )
                                .frame(width: geo.size.width * 1.5, height: geo.size.width * 1.5)
                                .blur(radius: 15) 
                                .rotationEffect(.degrees(buttonRotation))
                                .onAppear {
                                    withAnimation(.linear(duration: 15).repeatForever(autoreverses: false)) {
                                        buttonRotation = 360
                                    }
                                }
                            }
                            .frame(width: geo.size.width, height: geo.size.height)
                        }
                    }
                    .clipShape(Capsule())
                    .overlay(
                        Capsule()
                            .stroke(.white.opacity(0.2), lineWidth: 1)
                    )
                    .shadow(color: .green.opacity(0.3), radius: 10, x: 0, y: 5)
            }
            .onAppear {
                if coordinator.currentTutorialStep == .goToScanner {
                    coordinator.nextTutorialStep()
                }
            }
            .onDisappear {
                if coordinator.currentTutorialStep == .flowerFound {
                    coordinator.nextTutorialStep()
                }
            }
            .padding(.horizontal, 40)
            .padding(.bottom, 20)
        }
        .padding()
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button {
                    viewModel.backToMap()
                } label: {
                    Image(systemName: "xmark")
                        .foregroundColor(.primary)
                }
            }
        } .transition(.identity)
    }
}

#Preview {
    NavigationStack{
        DiscoveredFlowerView(card: CardStore.shared.allCards.first!, confidence: 0.9, viewModel: MapViewModel())
    }
    
}
