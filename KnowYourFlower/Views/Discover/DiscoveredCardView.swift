//
//  DiscoveredCardView.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 13/02/26.
//

import SwiftUI

struct FlipDetectionModifier: @MainActor AnimatableModifier {
    var rotation: Double
    @Binding var isFlipped: Bool

    var animatableData: Double {
        get { rotation }
        set { rotation = newValue }
    }

    func body(content: Content) -> some View {
        content
            .onAppear { updateFlip(rotation) }
            .onChange(of: rotation) { newValue in
                updateFlip(newValue)
            }
    }

    private func updateFlip(_ angle: Double) {
        let normalized = abs(angle.truncatingRemainder(dividingBy: 360))
        DispatchQueue.main.async {
            isFlipped = (normalized > 90 && normalized < 270)
        }
    }
}

import SwiftUI

struct DiscoveredCardView: View {
    let card: CardModel
    let viewModel: MapViewModel
    @EnvironmentObject var coordinator: AppCoordinator
    
    @State private var rotation: Double = 0
    @State private var scale: CGFloat = 1.0
    @State private var isFlipped = false
    @State private var finishAnimation = false
    @State private var shineProgress: CGFloat = -1.2
    @State private var showIridescent = false


    var body: some View {
        ZStack {
            
            Circle()
                .fill(card.selectedColor.colorValue.opacity(0.4))
                .frame(width: 250, height: 250)
                .blur(radius: 50)
                .scaleEffect(finishAnimation ? 1.5 : 0.5)
                .opacity(finishAnimation ? 1 : 0)
            
            VStack {
                ZStack {
                    ZStack {
                        CardView(card: card, isFlipped: isFlipped)
                            .modifier(FlipDetectionModifier(rotation: rotation, isFlipped: $isFlipped))
                            .rotation3DEffect(
                                .degrees(isFlipped ? 180 : 0),
                                axis: (x: 0, y: 1, z: 0)
                            )
                    }
                    .rotation3DEffect(
                        .degrees(rotation),
                        axis: (x: 0, y: 1, z: 0),
                        perspective: 0
                    )
                    .overlay {
                        if showIridescent {
                            iridescentShine
                        }
                    }
                }
                .scaleEffect(scale)
                .padding(.bottom, 50)
            }
            
        }
        .onAppear {
            startSequence()
        }
        .navigationBarBackButtonHidden(true)
        .toolbarVisibility(.hidden, for: .tabBar)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button {
                    viewModel.backToMap()
                } label: {
                    Image(systemName: "xmark")
                        .foregroundColor(.primary)
                }
            }
        }
    }
    
    private var iridescentShine: some View {
        GeometryReader { geo in
            LinearGradient(
                gradient: Gradient(colors: [
                    .clear,
                    Color.pink.opacity(0.4),
                    Color.blue.opacity(0.6),
                    Color.green.opacity(0.5),
                    Color.purple.opacity(0.6),
                    .clear
                ]),
                startPoint: .bottomLeading,
                endPoint: .topTrailing
            )
            .rotationEffect(.degrees(25))
            .offset(
                x: shineProgress * geo.size.width,
                y: -shineProgress * geo.size.height
            )
            .blendMode(.screen)
            .mask(
                RoundedRectangle(cornerRadius: 12)
                    .frame(width: geo.size.width,
                           height: geo.size.height)
            )
        }
        .allowsHitTesting(false)
    }
    
    private func startIridescentShine(duration: Double = 1.0) {
        shineProgress = -1.2
        showIridescent = true
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            withAnimation(.easeInOut(duration: duration)) {
                shineProgress = 1.2
            }
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + duration + 0.2) {
            showIridescent = false
        }
    }
    
    private func startSequence() {
        rotation = 0
        scale = 0.8
        finishAnimation = false
        
        withAnimation(.easeInOut(duration: 4.0)) {
            rotation = 360
            scale = 1.0
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
            withAnimation(.easeInOut(duration: 1.5)) {
                finishAnimation = true
            }
            startIridescentShine(duration: 1.0)
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 6.0) {
            proceedToNextStep()
        }
    }
    
    private func proceedToNextStep() {
        
        withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
            viewModel.backToMap()
            viewModel.showClickedCardView = false
            viewModel.selectedCard = nil

            if coordinator.currentTutorialStep == .openCard {
                    coordinator.nextTutorialStep()
                    Task {
                        try? await Task.sleep(nanoseconds: 3_000_000_000)
                        
                        await MainActor.run {
                            withAnimation(.easeInOut(duration: 1.0)) {
                                coordinator.nextTutorialStep()
                            }
                        }
                    }
                
                }            
            
            coordinator.goToCollectionAndShowCard(card)
        }
        
    }
}
