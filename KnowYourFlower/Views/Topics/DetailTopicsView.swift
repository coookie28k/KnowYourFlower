    //
    //  DetailTopicsView.swift
    //  KnowYourFlower
    //
    //  Created by Karyn Allyson Dassie Huamán on 20/02/26.
    //

    import SwiftUI

    struct DetailTopicsView: View {
        let question: Question
        
        var body: some View {
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {

                    LinearGradient(
                        colors: [question.cor1, question.cor2],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                    .frame(height: 150)

                    VStack(alignment: .leading, spacing: 20) {
                        Text(question.titulo)
                            .font(.system(.largeTitle, design: .serif, weight: .bold))
                            .foregroundStyle(.primary)
                        
                        if question.id == "conservation_status" {
                            Text("These symbols indicate the conservation status of the species:")
                                .font(.body)
                                .lineSpacing(8)
                                .foregroundStyle(.secondary)
    
                            HStack(spacing: 16) {
                                ForEach(ConservationStatus.allCases, id: \.self) { status in
                                    ConservationStatusView(status: status)
                                        .scaleEffect(1.5)
                                }
                            } .frame(maxWidth: .infinity)
    
                        }
                        Text(question.conteudo)
                            .font(.body)
                            .lineSpacing(8)
                            .foregroundStyle(.secondary)
                    }
                    .padding(24)
                }
                
            }
            .ignoresSafeArea(edges: .top) 
        }
    }


