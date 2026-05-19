//
//  InfoBullet.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 25/02/26.
//

import SwiftUI

struct InfoBullet: View {
    let icon: String
    let title: String
    let value: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Label(title, systemImage: icon)
                .font(.caption2)
                .fontWeight(.bold)
                .foregroundColor(.secondary)
            Text(value)
                .font(.caption)
                .fontWeight(.medium)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
