//
//  MapView.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 20/01/26.
//
import SwiftUI
import SceneKit

struct MapView: UIViewRepresentable {
    @ObservedObject var viewModel: MapViewModel

    func makeUIView(context: Context) -> SCNView {
        let scnView = SCNView()
        scnView.scene = createScene()
        scnView.allowsCameraControl = false
        scnView.backgroundColor = .black
        
        let pan = UIPanGestureRecognizer(target: context.coordinator, action: #selector(Coordinator.handlePan(_:)))
        scnView.addGestureRecognizer(pan)
        
        let tap = UITapGestureRecognizer(target: context.coordinator, action: #selector(Coordinator.handleTap(_:)))
        scnView.addGestureRecognizer(tap)
        
        return scnView
    }

    func updateUIView(_ uiView: SCNView, context: Context) {}

    func makeCoordinator() -> Coordinator {
        Coordinator(viewModel: viewModel)
    }

    func createScene() -> SCNScene {
        let scene = SCNScene()
        //sphere
        let sphere = SCNSphere(radius: 100)
        let material = SCNMaterial()
        material.diffuse.contents = UIImage(named: "panorama")
        material.isDoubleSided = true
        sphere.firstMaterial = material
        
        let sphereNode = SCNNode(geometry: sphere)
        sphereNode.scale = SCNVector3(-1, 1, 1)
        sphereNode.eulerAngles.y = .pi
        scene.rootNode.addChildNode(sphereNode)
        //camera
        let cameraNode = SCNNode()
        cameraNode.camera = SCNCamera()
        cameraNode.camera?.fieldOfView = 120
        cameraNode.position = SCNVector3Zero
        scene.rootNode.addChildNode(cameraNode)
        
        for plant in PlantStore.shared.allPlants {
            let position = SCNVector3(
                Float(plant.coordinateX),
                Float(plant.coordinateY),
                Float(plant.coordinateZ)
            )
            
            addClickableArea(to: scene, position: position, name: plant.scientificName)
        }
        
        return scene
    }

    func addClickableArea(to scene: SCNScene, position: SCNVector3, name: String) {
        let geometry = SCNSphere(radius: 10.0)
        let material = SCNMaterial()
        material.diffuse.contents = UIColor.clear
        geometry.firstMaterial = material
        
        let node = SCNNode(geometry: geometry)
        node.position = position
        node.name = name
        node.opacity = 0.5
        scene.rootNode.addChildNode(node)
    }

    class Coordinator: NSObject {
        var viewModel: MapViewModel
        init(viewModel: MapViewModel) { self.viewModel = viewModel }
        
        @objc func handlePan(_ gesture: UIPanGestureRecognizer) {
            guard let view = gesture.view as? SCNView,
                  let cameraNode = view.scene?.rootNode.childNodes.first(where: { $0.camera != nil }) else { return }
            let translation = gesture.translation(in: view)
            cameraNode.eulerAngles.y -= Float(translation.x) * -(0.005)
            cameraNode.eulerAngles.x -= Float(translation.y) * -(0.005)
            gesture.setTranslation(.zero, in: view)
        }
        
        @MainActor @objc func handleTap(_ gesture: UITapGestureRecognizer) {
            let view = gesture.view as! SCNView
            let location = gesture.location(in: view)
            let hitResults = view.hitTest(location, options: [:])
            
            if let result = hitResults.first, let nodeName = result.node.name {
                viewModel.selectPlant(named: nodeName)
            }
        }
    }
}

#Preview {
    MapView(viewModel: MapViewModel())
        .ignoresSafeArea()
}
