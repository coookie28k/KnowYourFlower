    //
    //  ConservationStatus.swift
    //  KnowYourFlower
    //
    //  Created by Karyn Allyson Dassie Huamán on 09/02/26.
    //

    import SwiftUI

    enum ConservationStatus: String, CaseIterable, Codable, Hashable {
        case ex = "EX" // Extinct
        case ew = "EW" // Extinct in the Wild
        case cr = "CR" // Critically Endangered
        case en = "EN" // Endangered
        case vu = "VU" // Vulnerable
        case nt = "NT" // Near Threatened
        case lc = "LC" // Least Concern

        var backgroundColor: Color {
                switch self {
                case .ex, .ew: return Color.black
                case .cr:      return Color.red
                case .en:      return Color.orange
                case .vu:      return Color.yellow
                case .nt:      return Color(red: 0/255, green: 133/255, blue: 117/255)
                case .lc:      return Color(red: 0/255, green: 133/255, blue: 117/255)
                }
            }

        var textColor: Color {
            switch self {
            case .ex: return Color.red
            case .ew: return Color.white
            case .cr: return Color.white.opacity(0.8)
            case .en: return Color.white.opacity(0.8)
            case .vu: return Color.white.opacity(0.8)
            case .nt: return Color.white.opacity(0.8)
            case .lc: return Color.white
            }
        }
        
        var Name: String {
            switch self{
            case .ex: return "Extinct"
            case .ew: return "Extinct in the Wild"
            case .cr: return "Critically Endangered"
            case .en: return "Endangered"
            case .vu: return "Vulnerable"
            case .nt: return "Near Threatened"
            case .lc: return "Least Concern"
            }
        }
    }
