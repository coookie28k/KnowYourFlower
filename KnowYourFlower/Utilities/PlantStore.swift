//
//  PlantStore.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 23/02/26.
//

import Foundation
import Combine

class PlantStore: ObservableObject {
    @MainActor static let shared = PlantStore()
    @Published var allPlants: [PlantModel] = [
        PlantModel(scientificName: "Calliandra surinamensis", imageName: "photoCaliandra", coordinateX: -4, coordinateY: -4, coordinateZ: -30),
        PlantModel(scientificName: "Antigonon leptopus", imageName: "photoAntigonon", coordinateX: -1, coordinateY: 17, coordinateZ: -25),
        PlantModel(scientificName: "Handroanthus serratifolius", imageName: "photoHandroanthus", coordinateX: -20, coordinateY: 5, coordinateZ: -20),
        PlantModel(scientificName: "Passiflora edulis f. flavicarpa", imageName: "photoPassiflora", coordinateX: -10, coordinateY: 5, coordinateZ: 10),
        PlantModel(scientificName: "Musa acuminata Colla", imageName: "photoMusa", coordinateX: 15, coordinateY: 5, coordinateZ:15),
        PlantModel(scientificName: "Schlumbergera truncata", imageName: "photoSchlumbergera", coordinateX: 8, coordinateY: 8, coordinateZ: 60),
        PlantModel(scientificName: "Lantana camara", imageName: "photoLantana", coordinateX: 38, coordinateY: -20, coordinateZ:-20),
    ]
}


