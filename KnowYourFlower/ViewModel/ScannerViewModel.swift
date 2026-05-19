//
//  ScannerViewModel.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 23/02/26.
//

import SwiftUI
import CoreML
import Combine

@MainActor 
class ScannerViewModel: ObservableObject {
    @Published var prediction: FlowerClassifier.Prediction?
    @Published var isLoading = false
    @Published var scanSuccess = false
    
    private let classifier = FlowerClassifier()
    
    func processScan(for plant: PlantModel) {
        guard !isLoading && !scanSuccess else { return }
        isLoading = true
        
        guard let image = UIImage(named: plant.imageName) else {
            print("❌ Error: Image \(plant.imageName) not found.")
            isLoading = false
            return
        }
        
        Task {
            try? await Task.sleep(nanoseconds: 500_000_000)
            
            #if targetEnvironment(simulator)
            //print("[Simulator] Ignore CoreML, name.")
            
            let targetName = plant.scientificName.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
            
            CardStore.shared.discoverPlant(scientificName: plant.scientificName)
            self.scanSuccess = true
            
            #else
            do {
                let result = try classifier.predict(image: image)
                self.prediction = result
                
                let resultSpecies = result.species.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
                let targetName = plant.scientificName.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)

                if resultSpecies.contains(targetName) || targetName.contains(resultSpecies) {
                    CardStore.shared.discoverPlant(scientificName: plant.scientificName)
                    self.scanSuccess = true
                } else {
                    self.scanSuccess = false
                    print("Did not match name")
                }
            } catch {
                print("❌ Error in classification: \(error)")
            }
            #endif
            
            self.isLoading = false
        }
    }
}
