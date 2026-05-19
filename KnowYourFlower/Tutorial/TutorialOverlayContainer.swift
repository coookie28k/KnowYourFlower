//
//  TutorialOverlayContainer.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 25/02/26.
//

import SwiftUI

struct TutorialOverlayContainer: View {
    @EnvironmentObject var coordinator: AppCoordinator
    @Namespace private var tutorialTransition
    
    @State private var dragOffset: CGSize = .zero
    @State private var lastPosition: CGPoint = .zero

    var body: some View {
        GeometryReader { geometry in
            if coordinator.currentTutorialStep != .finished {
                let data = coordinator.currentTutorialData 
                
                VStack(spacing: 12) {
                    Text(data.text)
                        .font(.system(.headline, weight: .medium))
                        .multilineTextAlignment(.center)
                        .foregroundColor(.primary)
                        .padding(15)
                }
                .frame(width: 250)
                .glassEffect(.regular.interactive(), in: RoundedRectangle(cornerRadius: 20))
                .glassEffectID("tutorialBubble", in: tutorialTransition)
                
                .position(
                    x: (geometry.size.width * data.relativeX) + dragOffset.width,
                    y: (geometry.size.height * data.relativeY) + dragOffset.height
                )
                
                .gesture(
                    DragGesture()
                        .onChanged { value in
                            dragOffset = CGSize(
                                width: value.translation.width + lastPosition.x,
                                height: value.translation.height + lastPosition.y
                            )
                        }
                        .onEnded { value in
                            lastPosition = CGPoint(x: dragOffset.width, y: dragOffset.height)
                        }
                )
                .transition(.asymmetric(insertion: .scale.combined(with: .opacity), removal: .opacity))
            }
        }
        .ignoresSafeArea()
        .onChange(of: coordinator.currentTutorialStep) { _, _ in
            withAnimation(.spring()) {
                resetPosition()
            }
        }
    }
    
    private func resetPosition() {
        dragOffset = .zero
        lastPosition = .zero
    }
}

