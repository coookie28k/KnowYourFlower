//
//  FlowerColorView.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 11/02/26.
//

import SwiftUI

struct FlowerColorView: View {
    let flowerColor: FlowerColor
    
    var body: some View {
        Group {
            if flowerColor == .colorful {
                Circle()
                    .fill(AngularGradient(
                        gradient: Gradient(colors: FlowerColor.gradientColors),
                        center: .center
                    ))
            } else {
                Circle()
                    .fill(flowerColor.colorValue)
            }
        }
        .frame(width: 30, height: 30)
        .overlay(
            Circle().stroke(Color.gray.opacity(0.1), lineWidth: 2)
        )

    }
}

