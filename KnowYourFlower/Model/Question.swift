//
//  Question.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 20/02/26.
//

import Foundation
import SwiftUI

struct Question: Identifiable, Hashable {
    let id: String
    let titulo: String
    let icone: String
    let cor1: Color
    let cor2: Color
    let conteudo: String
}
