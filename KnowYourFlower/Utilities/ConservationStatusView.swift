//
//  ConservationStatusView.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 09/02/26.
//

import SwiftUI

struct ConservationStatusView: View {
    let status: ConservationStatus
    
    var body: some View {
        Text(status.rawValue)
            .font(.system(size: 9.5, weight: .bold))
            .foregroundColor(status.textColor)
            .frame(width: 20, height: 20)
            .background(status.backgroundColor)
            .clipShape(Circle())
            .overlay(
                Circle().stroke(Color.gray.opacity(0.5), lineWidth: 0.5)
            )
    }
}

#Preview {
    HStack {
        ForEach(ConservationStatus.allCases, id: \.self) { status in
            ConservationStatusView(status: status)
                .scaleEffect(2.0)
        }
    }
    .padding()
}
