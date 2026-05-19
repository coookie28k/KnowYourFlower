//
//  TopicsCardView.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 20/02/26.
//

import SwiftUI

struct TopicsCard: View {
    let question: Question
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: question.icone)
                .font(.title2)
                .foregroundStyle(.white)
                .frame(width: 50, height: 50)
                .background(
                    Circle()
                        .fill(.white.opacity(0.15))
                        .overlay(Circle().stroke(.white.opacity(0.2), lineWidth: 1))
                )
            
            Text(question.titulo)
                .font(.system(.headline, design: .rounded, weight: .bold)) 
                .foregroundStyle(.white)
                .multilineTextAlignment(.leading)
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.caption.bold())
                .foregroundStyle(.white.opacity(0.5))
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .background(
            ZStack {
                Capsule()
                    .fill(
                        LinearGradient(
                            colors: [question.cor1, question.cor2],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                
               Capsule()
                    .stroke(
                        LinearGradient(
                            colors: [.white.opacity(0.6), .clear, .white.opacity(0.1)],
                            startPoint: .top,
                            endPoint: .bottom
                        ),
                        lineWidth: 2
                    )
                    .blur(radius: 0.5)
                
                Capsule()
                    .fill(
                        LinearGradient(
                            colors: [.white.opacity(0.3), .clear],
                            startPoint: .top,
                            endPoint: .center
                        )
                    )
                    .offset(y: -2)
            }
        )
       .overlay(
            Capsule()
                .stroke(.white.opacity(0.4), lineWidth: 0.5)
        )
        .clipShape(Capsule())
        .shadow(color: question.cor1.opacity(0.3), radius: 8, x: 0, y: 4)
    }
}
