//
//  LevelIndicator.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 25/02/26.
//

import SwiftUI

struct LevelIndicator: View {
    let value: Int
    let color: Color
    var maxValue: Int = 5 
    
    var body: some View {
        HStack(spacing: 4) {
            ForEach(1...maxValue, id: \.self) { index in
                RoundedRectangle(cornerRadius: 2)
                    .fill(index <= value ? color : Color.secondary.opacity(0.4))
                    .frame(height: 6)
            }
        }
    }
}
