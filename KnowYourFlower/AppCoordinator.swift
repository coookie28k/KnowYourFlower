//
//  AppCoordinator.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 09/02/26.
//

import SwiftUI
import Combine

public enum RootView: Sendable {
    case tab
    case phases
    case home
    case tutorial
}

public enum AppTab: Hashable {
    case discover
    case collection
    case topics
}

@MainActor
public final class AppCoordinator: ObservableObject {
    @Published public var root: RootView
    @Published public var selectedTab: AppTab = .discover
    @Published public var collectionPath = NavigationPath()
    
    @Published public var currentTutorialStep: TutorialStep = .welcomeDiscover
    private var completedSteps: Set<TutorialStep> = []
    private let totalStepsToFinish = 7
    
    public var mapViewModel = MapViewModel()
    
    public init(root: RootView) {
        self.root = root
        if root == .tutorial {
            self.completedSteps.insert(.welcomeDiscover)
        }
    }
    
    public func registerWelcomeStep() {
        if !completedSteps.contains(.welcomeDiscover) {
            advance(to: .welcomeDiscover)
        }
    }
    
    public var currentTutorialData: TutorialMessage {
        currentTutorialStep.data
    }
    
    public func nextTutorialStep() {
        if currentTutorialStep.rawValue < TutorialStep.finished.rawValue {
            if let next = TutorialStep(rawValue: currentTutorialStep.rawValue + 1) {
                advance(to: next)
            }
        }
    }

    private func advance(to step: TutorialStep) {
        withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
            if step == .finished {
                currentTutorialStep = .finished
                root = .tab
                //print("🏆 Root: .tab")
                return
            }

            if completedSteps.contains(step) { return }
            
            currentTutorialStep = step
            completedSteps.insert(step)
            
            //print("step: \(step.rawValue) registered. Total: \(completedSteps.count)/\(totalStepsToFinish)")
        }
    }
    
    func goToCollectionAndShowCard(_ card: CardModel) {
        self.collectionPath = NavigationPath()
        self.selectedTab = .collection
        
        self.collectionPath.append(card)
    }
}

