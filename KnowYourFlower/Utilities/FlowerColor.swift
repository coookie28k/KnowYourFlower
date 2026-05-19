//
//  FlowerColor.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 11/02/26.
//

import SwiftUI
import Foundation

enum FlowerColor: String, CaseIterable, Identifiable, Codable, Hashable {
    case colorful = "Colorful"
    case blue = "Blue"
    case purple = "Purple"
    case pink = "Pink"
    case red = "Red"
    case orange = "Orange"
    case yellow = "Yellow"
    case green = "Green"
    case white = "White"
    case gray = "Gray"
    case black = "Black"
    
    var id: String { self.rawValue }
    
    var colorValue: Color {
        switch self {
        case .red:
            return Color(red: 245/255, green: 25/255, blue: 53/255)
        
        case .orange:
            return Color(red: 255/255, green: 122/255, blue: 0/255)
        case .yellow:
            return Color(red: 255/255, green: 196/255, blue: 0/255)
        case .green:
            return Color(red: 58/255, green: 188/255, blue: 46/255)
        case .white:
            return Color(red: 240/255, green: 240/255, blue: 240/255) 
        case .blue:
            return Color(red: 0/255, green: 124/255, blue: 255/255)
        case .purple:
            return Color(red: 161/255, green: 54/255, blue: 153/255)
        
        
        case .gray:
            return Color(red: 149/255, green: 175/255, blue: 192/255)
        case .black:
            return Color(red: 19/255, green: 15/255, blue: 64/255)
        case .pink:
            return Color(red: 255/255, green: 56/255, blue: 160/255)
        case .colorful:
            return .clear
        }
    }
    
    static var gradientColors: [Color] {
            return [
                FlowerColor.red.colorValue,
                FlowerColor.orange.colorValue,
                FlowerColor.yellow.colorValue,
                FlowerColor.green.colorValue,
                Color.teal
                ,
                FlowerColor.blue.colorValue,
                Color.indigo,
                Color(red: 176/255, green: 39/255, blue: 226/255),
                FlowerColor.pink.colorValue,
                Color.pink,
                FlowerColor.red.colorValue
            ]
        }
    
}

extension FlowerColor {
    var sectionStyle: AnyShapeStyle {
        switch self {
        case .colorful:
            return AnyShapeStyle(
                LinearGradient(
                    colors: [Color.red.opacity(0.2), Color.blue.opacity(0.2), Color.purple.opacity(0.2)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
        default:
            return AnyShapeStyle(self.colorValue)
        }
    }
}
