//
//  TabBarView.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 20/01/26.
//

import SwiftUI
import Combine

struct TabBarView: View {
    @EnvironmentObject var coordinator: AppCoordinator
    @StateObject var sharedDeck = CollectionViewModel()
    @StateObject private var questionStore = QuestionStore()
    @ObservedObject var viewModel: MapViewModel
    
    init(viewModel: MapViewModel) {
        self.viewModel = viewModel
        let largeFontDescriptor = UIFont.preferredFont(forTextStyle: .extraLargeTitle).fontDescriptor.withDesign(.serif)!
        let titleFontDescriptor = UIFont.preferredFont(forTextStyle: .headline).fontDescriptor.withDesign(.serif)!
        
        UINavigationBar.appearance().largeTitleTextAttributes = [
            .font: UIFont(descriptor: largeFontDescriptor, size: 0.0)
        ]
        
        UINavigationBar.appearance().titleTextAttributes = [
            .font: UIFont(descriptor: titleFontDescriptor, size: 0.0)
        ]
    }
    
    private var selectedTabBinding: Binding<AppTab> {
        Binding(
            get: { coordinator.selectedTab },
            set: { newValue in
                if newValue != coordinator.selectedTab {
                    coordinator.collectionPath = NavigationPath()
                }
                coordinator.selectedTab = newValue
            }
        )
    }
    
    private var collectionPathBinding: Binding<NavigationPath> {
        Binding(
            get: { coordinator.collectionPath },
            set: { coordinator.collectionPath = $0 }
        )
    }
    
    
    var body: some View {
        TabView(selection: selectedTabBinding) {
            
            Tab("Discover", systemImage: "map", value: .discover) {
                DiscoverMainView(viewModel: viewModel)
                                
            }
            
            Tab("Collection", systemImage: "square.stack.3d.up.fill", value: .collection) {
                NavigationStack(path: collectionPathBinding) {
                    CollectionView()
//                        .navigationDestination(for: CardModel.self) { card in
//                            ClickedCardView(card: card)
//                        }
                }
            }
            
            Tab("Topics", systemImage: "bubble.left.and.text.bubble.right.fill", value: .topics) {
                NavigationStack {
                    TopicsView()
                        .navigationDestination(for: Question.self) { question in
                            DetailTopicsView(question: question)
                        }
                }
            }
        }
        .environmentObject(sharedDeck)
        .environmentObject(questionStore)
    }
}
