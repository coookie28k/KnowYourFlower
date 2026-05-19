//
//  CardStore.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 09/02/26.
//

import Foundation
import Combine

class CardStore: ObservableObject {
    @MainActor static let shared = CardStore()

    private let saveKey = "SavedCards"

    @Published var allCards: [CardModel] = [] {
        didSet {
            saveData()
        }
    }
    
    @MainActor
    private init() {
        if let loadedCards = loadData() {
            self.allCards = loadedCards
        } else {
            setupDefaultCards()
        }
    }

    
    @MainActor
    private func setupDefaultCards() {
        self.allCards = [
            CardModel(
                plantData: PlantStore.shared.allPlants[0],
                commonName: "Pink Powderpuff",
                paintingName: "paintingCaliandra",
                origin: "South America",
                conservationStatus: .lc,
                toxicity: "Non-toxic",
                distribution: "Tropical regions",
                lifespan: "Perennial",
                uses: "Ornamental, Hedges",
                environmentalImpact: "Well-adapted in Brazil. Supports hummingbirds and bees. Not typically invasive.",
                funFact: "Flowers close at night or during rain to protect pollen.",
                growthHabit: "Woody Shrub",
                filteringLevel: 3,
                resilienceLevel: 4,
                pollinationLevel: 5,
                additionDate: Date().addingTimeInterval(-600),
                availableColors: [.pink],
                selectedColor: .pink
            ),
            CardModel(
                plantData: PlantStore.shared.allPlants[1],
                commonName: "Coral Vine",
                paintingName: "paintingAntigonon",
                origin: "Mexico/Central America",
                //conservationStatus: .lc,
                toxicity: "Non-toxic",
                distribution: "Widespread in tropical areas",
                lifespan: "Perennial",
                uses: "PANC (Flowers/Roots), Bee fodder",
                environmentalImpact: "Can be invasive, smothering native trees if not managed.",
                funFact: "Known as 'Honey Vine' because it's a favorite for bees.",
                growthHabit: "Climbing Vine",
                filteringLevel: 2,
                resilienceLevel: 5,
                pollinationLevel: 5,
                additionDate: Date().addingTimeInterval(-1200),
                availableColors: [.pink, .white],
                selectedColor: .pink
            ),
            CardModel(
                plantData: PlantStore.shared.allPlants[2],
                commonName: "Yellow Ipe",
                paintingName: "paintingHandroanthus",
                origin: "Brazil / South America",
                conservationStatus: .en,
                toxicity: "Non-toxic",
                distribution: "Amazon, Atlantic Forest, Cerrado",
                lifespan: "Long-lived tree",
                uses: "PANC (Flowers), Timber, Reforestation",
                environmentalImpact: "Key species for carbon sequestration and forest health.",
                funFact: "Brazil's national tree; blooms best when the tree loses all leaves.",
                growthHabit: "Large Tree",
                filteringLevel: 5,
                resilienceLevel: 3,
                pollinationLevel: 4,
                additionDate: Date().addingTimeInterval(-1800),
                availableColors: [.yellow],
                selectedColor: .yellow
            ),
            CardModel(
                plantData: PlantStore.shared.allPlants[3],
                commonName: "Sour Passion Fruit",
                paintingName: "paintingPassiflora",
                origin: "South America",
                //conservationStatus: .lc,
                toxicity: "Non-toxic",
                distribution: "Tropical and Subtropical Americas",
                lifespan: "Short-lived Perennial",
                uses: "Food (Fruit), Medicine",
                environmentalImpact: "Vital for large native bees like Xylocopa (Mamangava).",
                funFact: "Name comes from the 'Passion' of Christ symbols found in the flower.",
                growthHabit: "Herbaceous Vine",
                filteringLevel: 2,
                resilienceLevel: 3,
                pollinationLevel: 4,
                additionDate: Date().addingTimeInterval(-2400),
                availableColors: [.white],
                selectedColor: .white
            ),
            CardModel(
                plantData: PlantStore.shared.allPlants[4],
                commonName: "Dwarf Banana",
                paintingName: "paintingMusa",
                origin: "Southeast Asia",
                conservationStatus: .lc,
                toxicity: "Non-toxic",
                distribution: "Global tropical regions",
                lifespan: "Perennial",
                uses: "PANC (Heart/Peel), Fruit, Fiber",
                environmentalImpact: "Excellent for soil moisture and nutrient cycling.",
                funFact: "The banana plant is technically the world's largest herb, not a tree.",
                growthHabit: "Large Herb",
                filteringLevel: 4,
                resilienceLevel: 4,
                pollinationLevel: 3,
                additionDate: Date().addingTimeInterval(-3000),
                availableColors: [.purple, .pink],
                selectedColor: .purple
            ),
            CardModel(
                plantData: PlantStore.shared.allPlants[5],
                commonName: "May Flower",
                paintingName: "paintingSchlumbergera",
                origin: "Brazil (Atlantic Forest)",
                conservationStatus: .vu,
                toxicity: "Non-toxic",
                distribution: "Endemic to SE Brazil mountains",
                lifespan: "Perennial",
                uses: "PANC (Flowers), Ornamental",
                environmentalImpact: "Crucial nectar source for hummingbirds in autumn/winter.",
                funFact: "Blooms specifically when days get shorter (May in Brazil).",
                growthHabit: "Epiphytic Cactus",
                filteringLevel: 2,
                resilienceLevel: 4,
                pollinationLevel: 5,
                additionDate: Date().addingTimeInterval(-3600),
                availableColors: [.pink, .red, .white, .orange, .purple, .yellow],
                selectedColor: .pink
            ),
            CardModel(
                plantData: PlantStore.shared.allPlants[6],
                commonName: "Shrub Verbena",
                paintingName: "paintingLantana",
                origin: "Americas",
                //conservationStatus: .lc,
                toxicity: "Toxic to Pets",
                distribution: "Tropical/Subtropical regions",
                lifespan: "Perennial",
                uses: "Ornamental, Butterflies",
                environmentalImpact: "Great for butterflies in Brazil; world-class invasive elsewhere.",
                funFact: "Flowers change color after pollination to signal insects.",
                growthHabit: "Shrub",
                filteringLevel: 3,
                resilienceLevel: 5,
                pollinationLevel: 5,
                additionDate: Date().addingTimeInterval(-4200),
                availableColors: [.colorful, .yellow, .pink, .orange, .red, .white],
                selectedColor: .colorful
            )
        ]

    }
    
    
    private func saveData() {
            if let encoded = try? JSONEncoder().encode(allCards) {
                UserDefaults.standard.set(encoded, forKey: saveKey)
            }
        }
        
    private func loadData() -> [CardModel]? {
        if let data = UserDefaults.standard.data(forKey: saveKey) {
            if let decoded = try? JSONDecoder().decode([CardModel].self, from: data) {
                return decoded
            }
        }
        return nil
    }
    
    func discoverPlant(scientificName: String) {
        if let index = allCards.firstIndex(where: { $0.scientificName == scientificName }) {
            if !allCards[index].discovered {
                allCards[index].discovered = true
                allCards[index].quantity += 1
                allCards[index].additionDate = Date()
                
                let updatedList = allCards
                self.allCards = updatedList
                
            }
        }
    }
}

