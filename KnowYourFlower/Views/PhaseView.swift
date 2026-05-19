//
//  PhaseView.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 20/01/26.
//

import SwiftUI

struct PhaseView: View {
    @State private var viewModel = PhaseViewModel()
    @EnvironmentObject var coordinator: AppCoordinator
    @Namespace private var phaseTransition
    @State private var rotation: Double = 0
    
    var body: some View {
        ZStack {
            Image("janela")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
            
            GeometryReader { geo in
                AngularGradient(
                    colors: [.accentColor, .cyan, .mint, .green, .accentColor],
                    center: .center
                )
                .frame(width: geo.size.width * 2, height: geo.size.width * 2)
                .blur(radius: 70)
                .rotationEffect(.degrees(rotation))
                .offset(y: geo.size.height * 0.2)
                .onAppear {
                    withAnimation(.linear(duration: 20).repeatForever(autoreverses: false)) {
                        rotation = 360
                    }
                }
            }
            .ignoresSafeArea()
            .mask(
                LinearGradient(
                    colors: [.black, .black.opacity(0.8), .black.opacity(0.3), .black.opacity(0.1), .clear, .clear, .clear, .clear, .clear],
                    startPoint: .bottom,
                    endPoint: .top
                ) .ignoresSafeArea()
            )
            GlassEffectContainer(spacing: 2) {
                VStack(spacing: 30) {
                    Spacer()
                    
                    Text(viewModel.currentPhase.text)
                        .font(.system(.title3, weight: .medium))
                        .multilineTextAlignment(.center)
                        .foregroundColor(.primary)
                        .padding(25)
                        .frame(maxWidth: 300)
                        .glassEffect(.regular.interactive(), in: RoundedRectangle(cornerRadius: 25))
                        .glassEffectID("phaseContent", in: phaseTransition)
                        .clipShape(RoundedRectangle(cornerRadius: 25))
                        .animation(.spring(response: 0.5, dampingFraction: 0.8), value: viewModel.currentPhase.text)
                    
                    Button {
                        withAnimation(.spring(response: 0.6, dampingFraction: 0.7)) {
                            if viewModel.currentPhase.id <= 4 {
                                viewModel.nextPhase()
                            } else {
                                coordinator.root = .tutorial
                            }
                        }
                    } label: {
                        Text("Tap to continue")
                            .font(.system(.headline))
                            .foregroundColor(.primary)
                    }
                }
            }
        }
    }
}


