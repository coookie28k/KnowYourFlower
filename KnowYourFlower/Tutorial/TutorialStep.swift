//
//  TutorialStep.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 26/02/26.
//

import SwiftUI

public enum TutorialStep: Int, CaseIterable {
    case welcomeDiscover = 0
    case goToScanner = 1
    case flowerFound = 2
    case openCard = 3
    case tapAndDragCard = 4
    case continueToExplore = 5
    case finished = 6

    var data: TutorialMessage {
        switch self {
        case .welcomeDiscover:
            return TutorialMessage(
                text: "Swipe to explore the map. Tap on a flower to discover more about it.",
                relativeX: 0.5,
                relativeY: 0.20
            )
        case .goToScanner:
            return TutorialMessage(
                text: "Tap and drag to wipe the entire screen to reveal and identify the flower",
                relativeX: 0.5,
                relativeY: 0.15
            )
        case .flowerFound:
            return TutorialMessage(
                text: "Great! You found a new species. Tap to see what is this 'card' thing...",
                relativeX: 0.5,
                relativeY: 0.16
            )
        case .openCard:
            return TutorialMessage(
                text: "Wow! It's beautiful isn't it?",
                relativeX: 0.5,
                relativeY: 0.20
            )
        case .tapAndDragCard:
            return TutorialMessage(
                text: "Tap the card to flip it over, or drag it to see it from different angles!",
                relativeX: 0.5,
                relativeY: 0.11
            )
        case .continueToExplore:
            return TutorialMessage(
                text: "Here you can learn about the plant too.",
                relativeX: 0.5,
                relativeY: 0.12
            )
        case .finished:
            return TutorialMessage(text: "", relativeX: 0, relativeY: 0)
        }
    }
}
