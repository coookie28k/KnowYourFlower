//
//  HomeView.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 20/01/26.
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject var coordinator: AppCoordinator
    @AppStorage("isFirstUsage") private var isFirstUsage = true
    
    var body: some View {
        ZStack {

            Image("folhas3")
                .resizable()
                .aspectRatio(contentMode: .fill)

            VStack {
                Text("Know\nYour\nFlower")
                    .font(.system(size: 75, weight: .bold, design: .serif))
                    .multilineTextAlignment(.center)
                    .foregroundColor(.primary)
            }
        }
        .onAppear {
            startLoadingProcess()
        }
    }

    private func startLoadingProcess() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
            withAnimation(.easeInOut(duration: 0.5)) {
                if isFirstUsage {
                    self.$isFirstUsage.wrappedValue = false
                    coordinator.root = .phases
                } else {
                    coordinator.root = .tab
                }
            }
        }
    }
}

#Preview {
    HomeView()
}
