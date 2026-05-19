//
//  FloweClassifier.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 20/02/26.
//

import UIKit
import CoreML
import Foundation

final class FlowerClassifier {

    struct Prediction: Sendable, Equatable {
        let species: String
        let confidence: Double
    }

    private var model: BrFlowerClassifier1?

    init() {
        #if !targetEnvironment(simulator)
        do {
            model = try BrFlowerClassifier1(configuration: .init())
        } catch {
            fatalError("❌ Failed to load BrFlowerClassifier1: \(error)")
        }
        #else
            //print("ignore CoreML.")
        #endif
    }

    func predict(image: UIImage) throws -> Prediction {
        #if targetEnvironment(simulator)
        return Prediction(species: "Simulated Flower", confidence: 1.0)
        #else
        
        guard let model = model else {
            throw NSError(domain: "FlowerClassifier", code: -1, userInfo: [NSLocalizedDescriptionKey: "Modelo não disponível"])
        }

        guard let cgImage = image.cgImage else {
            throw NSError(domain: "FlowerClassifier", code: -1, userInfo: [NSLocalizedDescriptionKey: "Invalid UIImage"])
        }

        let input = try BrFlowerClassifier1Input(imageWith: cgImage)
        let output = try model.prediction(input: input)

        let rawSpecies = output.target
        let species = rawSpecies.replacingOccurrences(of: "_", with: " ")
        let confidence = output.targetProbability[rawSpecies] ?? 0

        return Prediction(species: species, confidence: confidence)
        #endif
    }
}

