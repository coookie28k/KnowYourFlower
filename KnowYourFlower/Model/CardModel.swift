//
//  CardModel.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 09/02/26.
//
import Foundation

struct CardModel: Identifiable, Hashable, Codable {
    var id = UUID()
    let plantData: PlantModel
    var scientificName: String {
        return plantData.scientificName
    }
    let commonName: String
    let paintingName: String
    let origin: String
    var conservationStatus: ConservationStatus? = nil
    let toxicity: String
    let distribution: String
    let lifespan: String
    let uses: String
    let environmentalImpact: String
    let funFact: String
    
    let growthHabit: String
    let filteringLevel: Int
    let resilienceLevel: Int
    let pollinationLevel: Int
    
    
    var discovered: Bool = false
    var additionDate: Date = Date()
    var quantity: Int = 0
    let availableColors: [FlowerColor]
    var selectedColor: FlowerColor  
}

