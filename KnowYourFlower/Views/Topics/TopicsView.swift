//
//  TopicsView.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 19/02/26.
//

import SwiftUI

struct TopicsView: View {
    @EnvironmentObject var coordinator: AppCoordinator
    @EnvironmentObject var store: QuestionStore
    
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                ForEach(store.questions) { question in
                    NavigationLink {
                        DetailTopicsView(question: question)
                    } label: {
                        TopicsCard(question: question)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding()
        }
        .navigationTitle("Topics")
        .toolbarTitleDisplayMode(.inlineLarge)
    }
}

#Preview {
    NavigationStack{
        TopicsView()
    }
}
