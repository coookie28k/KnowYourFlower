//
//  Scanner.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 20/01/26.
//

import SwiftUI

struct ScannerView: View {
    var plant: PlantModel
    var card: CardModel
    @EnvironmentObject var coordinator: AppCoordinator
    @ObservedObject var viewModel: MapViewModel
    @StateObject private var scannerVM = ScannerViewModel()
    
    @Environment(\.dismiss) var dismiss
    @State private var isProcessing = false
    @State private var didFinishScan = false
    @State private var cleanedDots: Set<Int> = []
    private let hapticFeedback = UISelectionFeedbackGenerator()
    
    let rows = 10
    let columns = 8
    let brushRadius: CGFloat = 40
    
    var body: some View {
        ZStack {
            Image(plant.imageName)
                .resizable()
                .scaledToFill()
                .frame(minWidth: 0, maxWidth: .infinity)
                .ignoresSafeArea()
            
            if !didFinishScan {
                GeometryReader { geo in
                    let dotWidth = geo.size.width / CGFloat(columns)
                    let dotHeight = geo.size.height / CGFloat(rows)
                    
                    ZStack {
                        Color.black.opacity(0.001)
                            .gesture(
                                DragGesture(minimumDistance: 5)
                                    .onChanged { value in
                                        updateCleanedArea(at: value.location, in: geo.size)
                                    }
                            )
                        
                        Canvas { context, size in
                            for row in 0..<rows {
                                for col in 0..<columns {
                                    let index = row * columns + col
                                    if !cleanedDots.contains(index) {
                                        let rect = CGRect(
                                            x: CGFloat(col) * dotWidth,
                                            y: CGFloat(row) * dotHeight,
                                            width: dotWidth,
                                            height: dotHeight
                                        )
                                        context.fill(Path(roundedRect: rect.insetBy(dx: 1, dy: 1), cornerRadius: 2), with: .color(.white.opacity(0.4)))
                                    }
                                }
                            }
                        }
                        .allowsHitTesting(false)
                        .blur(radius: 1)
                        .drawingGroup()
                    }
                }
                .ignoresSafeArea()
            }
            
            if scannerVM.isLoading {
                Color.black.opacity(0.5).ignoresSafeArea()
                ProgressView("Analyzing Species...")
                    .font(.headline)
                    .foregroundColor(.white)
            }
        }
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button {
                    viewModel.backToMap()
                } label: {
                    Image(systemName: "xmark").foregroundColor(.primary)
                }
            }
        }
        .navigationBarBackButtonHidden(true)
        .toolbarVisibility(.hidden, for: .tabBar)
        .navigationDestination(isPresented: $didFinishScan) {
            if let cardDoStore = CardStore.shared.allCards.first(where: { $0.scientificName == plant.scientificName }) {
                DiscoveredFlowerView(
                    card: cardDoStore, 
                    confidence: scannerVM.prediction?.confidence ?? 0,
                    viewModel: viewModel
                )
            }
        }
        .onChange(of: scannerVM.scanSuccess) { success in
            if success {
                withAnimation(.easeInOut) {
                    didFinishScan = true
                }
            } else {
                print("erro scan")
            }
        }
    }
    
    private func updateCleanedArea(at location: CGPoint, in size: CGSize) {
        guard !didFinishScan && !isProcessing else { return }
        
        let colWidth = size.width / CGFloat(columns)
        let rowHeight = size.height / CGFloat(rows)
        
        let targetCol = Int(location.x / colWidth)
        let targetRow = Int(location.y / rowHeight)
        
       guard targetCol >= -1 && targetCol <= columns && targetRow >= -1 && targetRow <= rows else { return }

        var newlyAdded = false
        
        for r in (targetRow-1)...(targetRow+1) where r >= 0 && r < rows {
            for c in (targetCol-1)...(targetCol+1) where c >= 0 && c < columns {
                let index = r * columns + c
                if cleanedDots.contains(index) { continue }
                
                let dotCenter = CGPoint(x: CGFloat(c) * colWidth + colWidth/2,
                                        y: CGFloat(r) * rowHeight + rowHeight/2)
                
                let dx = location.x - dotCenter.x
                let dy = location.y - dotCenter.y
                if (dx*dx + dy*dy) < (brushRadius * brushRadius) {
                    cleanedDots.insert(index)
                    newlyAdded = true
                }
            }
        }
        
        if newlyAdded {
            hapticFeedback.selectionChanged()
            checkCompletion()
        }
    }
    
    private func checkCompletion() {
        let totalDots = rows * columns
        if !isProcessing && Double(cleanedDots.count) >= Double(totalDots) * 0.8 {
                isProcessing = true 
                UINotificationFeedbackGenerator().notificationOccurred(.success)
                scannerVM.processScan(for: plant)
            }
    }
}
