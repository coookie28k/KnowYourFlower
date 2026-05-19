//
//  PlantModel.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 23/02/26.
//

import Foundation


struct PlantModel: Codable, Identifiable, Hashable {
    var id = UUID()
    let scientificName: String
    let imageName: String
    let coordinateX: Int
    let coordinateY: Int
    let coordinateZ: Int
}
