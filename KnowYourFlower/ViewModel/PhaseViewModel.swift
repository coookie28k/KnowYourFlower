//
//  PhaseViewModel.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 27/01/26.
//

import SwiftUI

@Observable
class PhaseViewModel {
    var phases: [PhaseModel] = []
    var currentIndex: Int = 0
    
    init() {
        self.phases = [
            PhaseModel(id: 1, text: "Have you ever noticed the blooming treasures hidding in plain sight?"),
            PhaseModel(id: 2, text: "I am Alfredo, your new cat. I see how these everyday flowers work hard, even when they go unnoticed."),
            PhaseModel(id: 3, text: "These plants mitigate heat absorption and filter  pollutants, making our neighborhood a healthier and a prettier place to live."),
            PhaseModel(id: 4, text: "They perform essential  functions regardless of our awareness; but their invisibility makes them vulnerable to urban degradation."),
            PhaseModel(id: 5, text: "What are you holding there? Is that an iPhone? You can discover new flowers by identifying them and collecting cards!"),
            
        ]
    }
    
    func nextPhase() {
        if currentIndex < phases.count - 1 {
            currentIndex += 1
        }
    }
    
    var currentPhase: PhaseModel {
        phases[currentIndex]
    }
}
