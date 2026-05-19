//
//  SortOption.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 11/02/26.
//

enum SortOption: String, CaseIterable, Identifiable{
    case recent = "Recentes"
    case name = "Nome"
    case quantity = "Número de cartas"
    var id: String { self.rawValue }
}
