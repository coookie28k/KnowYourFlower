//
//  TutorialMessage.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 25/02/26.
//

import SwiftUI

public struct TutorialMessage {
    let text: String
    let relativeX: CGFloat // 0.5 = Centro, 1.0 = Direita, 0.0 = Esquerda
    let relativeY: CGFloat // 0.1 = Topo, 0.5 = Meio, 0.9 = Fundo (TabBar)
}
