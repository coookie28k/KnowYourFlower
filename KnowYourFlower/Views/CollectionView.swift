//
//  CollectionView.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 20/01/26.
//

import SwiftUI

struct CollectionView: View {
    @EnvironmentObject var coordinator: AppCoordinator
    @EnvironmentObject var deckManager: CollectionViewModel
    @ObservedObject var store = CardStore.shared
    @Namespace var cardTransition
    @State private var rotation: Double = 0
    @State private var showCompletionAlert = false
    @AppStorage("hasShownCompletionAlert") private var hasShownCompletionAlert = false
    
    let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]
    
    var body: some View {
        ZStack{
            GeometryReader { geo in
                ZStack {
                    AngularGradient(
                        colors: [.accentColor, .cyan, .mint, .green, .accentColor],
                        center: .center
                    )
                    .frame(width: geo.size.width * 2, height: geo.size.width * 2) 
                    .blur(radius: 70)
                    .rotationEffect(.degrees(rotation))
                    .offset(y: -geo.size.height * 0.3) 
                    .onAppear {
                        withAnimation(.linear(duration: 20).repeatForever(autoreverses: false)) {
                            rotation = 360
                        }
                    }
                }
                .frame(width: geo.size.width)
                .clipped()
                
            }
            .ignoresSafeArea()
            .mask(
                LinearGradient(
                    colors: [.black, .black.opacity(0.8), .black.opacity(0.3), .black.opacity(0.1), .clear, .clear, .clear, .clear, .clear],
                    startPoint: .top,
                    endPoint: .bottom
                ) .ignoresSafeArea()
            )
            ScrollView {
                LazyVGrid(columns: columns, spacing: 8) {
                    ForEach(deckManager.sortedDiscoveredPlants) { plant in
                        ZStack{
                            Color.secondary.opacity(0.2)
                                .frame(width: 114, height: 186)
                                .cornerRadius(12)
            
                            VStack(spacing: 8) {
                                NavigationLink(value: plant) {
                                    CardView(card: plant, isFlipped: false, scale: 0.35)
                                        .frame(width: 99.75, height: 145.5)
                                        .cornerRadius(10.5)
                                        .shadow(color: Color.primary.opacity(0.2), radius: 5, x: 0, y: 4)
                                }
                                .buttonStyle(.plain)
                                .matchedTransitionSource(id: plant.id, in: cardTransition)
                                
                                Text(plant.commonName)
                                    .font(.caption)
                                    .bold()
                                    .lineLimit(1)
                            }
                        }
                        
                    }
                    
                }
                .padding()
            }
            .navigationTitle("Collection")
            .toolbarTitleDisplayMode(.inlineLarge)
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Menu {
                        Section("Sort by") {
                            
                            Picker("", selection: $deckManager.selectedSort) {
                                Label("Most Recent", systemImage: "clock").tag(SortOption.recent)
                                Label("Title", systemImage: "textformat").tag(SortOption.name)
                                Label("Quantity", systemImage: "number").tag(SortOption.quantity)
                            }
                        }
                        
                    } label: {

                        Image(systemName: "ellipsis")
                            .font(.title3)
                    }
                }
            }
            .navigationDestination(for: CardModel.self) { plant in
                            ClickedCardView(card: plant)
                .navigationTransition(.zoom(sourceID: plant.id, in: cardTransition))
                    }
        
            .overlay {
                if deckManager.sortedDiscoveredPlants.isEmpty {
                    ContentUnavailableView("No cards have been found yet",
                        systemImage: "lrectangle.portrait.fill",
                        description: Text("Tap the flowers on the Discover tab and find new cards."))
                }
            }
        }
        .onAppear {
            if deckManager.sortedDiscoveredPlants.count == 7 && !hasShownCompletionAlert {
                showCompletionAlert = true
            }
        }
        .alert("You found them all!", isPresented: $showCompletionAlert) {
            Button("Got it", role: .cancel) {
                self.showCompletionAlert = false
                self.hasShownCompletionAlert = true
            }
        } message: {
            Text("Don't stop now, keep exploring and learning—nature doesn't wait for anyone. Thanks for the experience!")
        }

    }
}

#Preview {
    NavigationStack {
        CollectionView()
            .environmentObject(CollectionViewModel())
    }
}
