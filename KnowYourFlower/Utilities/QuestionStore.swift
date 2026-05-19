//
//  QuestionStore.swift
//  KnowYourFlower
//
//  Created by Karyn Allyson Dassie Huamán on 20/02/26.
//

import Foundation
import SwiftUI
import Combine

@MainActor
class QuestionStore: ObservableObject {
    
    @Published var questions: [Question] = [
        
        Question(
            id: "about_me",
            titulo: "About me and Credits",
            icone: "star.fill",
            cor1: .accentColor,
            cor2: .cyan,
            conteudo: """
My name is Karyn Allyson, a Computer Engineering student at UNICAMP and a developer at the Apple Developer Academy. My journey to create this app is deeply rooted in my childhood memories of rural Espírito Santo and the resilient gardens of Rio de Janeiro. Inspired by my mother, who taught me to appreciate the beauty and importance of everyday plants, I created this app to turn "invisible" greenery into a source of community pride and environmental awareness. \n
All the plants in this app are rooted in meaningful memories from my life:\n
Pink Powderpuff: This is where it all began. While walking around my grandmother’s house in January, I saw this flower and everything "clicked." I call this “Flor da Mamãe” (Mother’s Flower) because it was one of the first plants my mother brought to my grandmother’s garden.\n
Coral Vine: This flower appears on the first screen with Alfredo, the cat inspired by my "son" (my girlfriend's cat). My father-in-law cultivates many plants, and one day, this vine bloomed everywhere while my girlfriend and I were sunbathing. We fell in love with its beauty instantly.\n
Yellow Ipê: My mother always tried to grow a small Ipê tree, and although it never actually bloomed, she still loves them. We always stop to admire these iconic trees whenever we see them in the streets.\n
Sour Passion Fruit: This is my mother’s favorite flower. During my last visit to my grandmother’s house, I saw one and took several photos to share with her.\n
Dwarf Banana: My grandfather used to harvest these at my grandmother’s house, and they were delicious. I still remember being scared the first time I saw the "banana heart" (the flower), but now I find it fascinating.\n
May Flower: One of my top three favorites. My mother cultivates them, and I am always shocked by their delicate beauty.\n
Shrub Verbena: A memory from my childhood. My mother and aunt taught me to play "he loves me, he loves me not" with this flower at my grandmother's house.

--- TECHNICAL CREDITS --- \n
Data & Identification: Flower identification features were developed using a dataset of 362 images sourced from Pl@ntNet (CC BY-SA) and GBIF (CC0 1.0, CC BY 4.0, and CC BY-NC 4.0). \n
Visual Assets: Collectible cards and stylized flower photos were generated using ChatGPT (DALL-E) to match the app's aesthetic. \n
Special Thanks: This project was built using SwiftUI and SceneKit, with knowledge from the Apple Developer Academy and tutorials by Antonio Bandeira Araújo for equirectangular 3D rendering.

"""
        ),
        
        Question(
            id: "know_to_preserve",
            titulo: "Know to Preserve",
            icone: "leaf.fill",
            cor1: .green,
            cor2: .mint,
            conteudo: """
Identifying plants is the first step toward protecting them. When we know the name of a species, we understand its origin, ecological role, and importance within an ecosystem.

Learning to identify native plants helps protect biodiversity and prevents the spread of invasive species — plants that grow aggressively outside their natural habitat and disrupt local ecosystems.

Environmental education empowers communities to make conscious decisions about what they plant, consume, and protect. Knowledge transforms passive observers into active guardians of nature.

To know is to care. To identify is to preserve.
"""
        ),
        
        
        Question(
            id: "conservation_status",
            titulo: "Conservation Status",
            icone: "exclamationmark.shield.fill",
            cor1: .orange,
            cor2: .red,
            conteudo: """
The conservation status of a species indicates the likelihood of it becoming extinct in the near future. It is a critical tool for scientists and policymakers to prioritize protection efforts.

The IUCN Red List is the most comprehensive inventory, classifying species into categories such as 'Least Concern', 'Vulnerable', 'Endangered', and 'Critically Endangered'.

Factors like population decline, habitat loss, and climate change determine these rankings. Understanding these labels helps us realize which flowers and plants need our immediate protection before they vanish forever.
"""
        ),
        
        // TERCEIRO LUGAR: PANC
        Question(
            id: "panc",
            titulo: "What is a PANC?",
            icone: "fork.knife",
            cor1: .green,
            cor2: .yellow,
            conteudo: """
PANC stands for "Plantas Alimentícias Não Convencionais", the Brazilian term for Non-Conventional Edible Plants. These are plants that have one or more edible parts but are not part of our daily industrial food chain.

Many "weeds" or garden flowers are actually highly nutritious PANCs. By rediscovering them, we promote food sovereignty, diversify our diet, and reduce dependence on monocultures.

In addition to being food, PANCs are often more resilient to local climates and require fewer pesticides. Exploring the edible world beyond the supermarket is a delicious way to preserve biodiversity.
"""
        ),
        
        Question(
            id: "pollution",
            titulo: "Who Breathes Pollution",
            icone: "smoke.fill",
            cor1: .gray,
            cor2: .black,
            conteudo: """
Environmental racism refers to the disproportionate exposure of marginalized communities to pollution, environmental hazards, and climate impacts.

Low-income neighborhoods and communities of color often live closer to highways, landfills, toxic industries, and areas with fewer green spaces. This leads to higher rates of respiratory diseases and heat-related illnesses.

Climate inequality deepens this injustice. Those who contribute least to global emissions often suffer the most severe consequences.

Environmental justice means ensuring that everyone has equal access to clean air, water, and green spaces.
"""
        ),
        
        Question(
            id: "bees",
            titulo: "The Disappearance of Bees",
            icone: "ant.fill",
            cor1: .yellow,
            cor2: .orange,
            conteudo: """
Bees are responsible for pollinating nearly one-third of the food we consume. Without them, ecosystems and food systems would collapse.

However, bee populations are declining due to pesticide use, habitat loss, climate change, and pollution.

The disappearance of bees threatens biodiversity, agriculture, and global food security.

Protecting bees means planting native flowers, reducing chemical use, and preserving natural habitats.
"""
        ),
        
        Question(
            id: "beekeeping",
            titulo: "Melipona Beekeeping",
            icone: "drop.fill",
            cor1: .brown,
            cor2: .yellow,
            conteudo: """
Meliponas are native stingless bees found in Brazil and other tropical regions. They play a crucial role in pollinating native plants and maintaining biodiversity.

Meliponiculture — the cultivation of stingless bees — is a sustainable practice that supports ecosystems without harming the bees.

Unlike industrial honey production, melipona beekeeping strengthens environmental conservation and respects traditional knowledge.

Supporting native bees protects forests.
"""
        ),
        
        Question(
            id: "global_warming",
            titulo: "Global Warming",
            icone: "flame.fill",
            cor1: .red,
            cor2: .orange,
            conteudo: """
Global warming is caused by the excessive emission of greenhouse gases from fossil fuels, deforestation, and industrial agriculture.

Rising global temperatures intensify droughts, floods, wildfires, and food insecurity.

Forests act as carbon sinks, absorbing CO2 and regulating the climate. When they are destroyed, the planet heats faster.

Fighting global warming requires systemic change, reforestation, and sustainable living.
"""
        ),
        
        Question(
            id: "flowers_quality_of_life",
            titulo: "Flowers and Quality of Life",
            icone: "camera.macro",
            cor1: .pink,
            cor2: .purple,
            conteudo: """
Flowers are not just decorative — they improve mental health, reduce stress, and enhance air quality.

Green spaces in cities lower temperatures, reduce pollution, and create safer, healthier environments.

Planting flowers connects people to nature and strengthens emotional well-being.

Small gardens can create big transformations in daily life.
"""
        ),
        
        Question(
            id: "urban_microforests",
            titulo: "Urban Microforests",
            icone: "tree.fill",
            cor1: .green,
            cor2: .cyan,
            conteudo: """
Urban microforests are small, densely planted areas designed to restore biodiversity within cities.

They cool neighborhoods, absorb carbon, reduce noise, and improve air quality.

Microforests are powerful tools against climate inequality, especially in underserved communities with limited green infrastructure.

Even small spaces can regenerate life.
"""
        ),
        
        Question(
            id: "health_and_enviroment",
            titulo: "Health and Environment",
            icone: "heart.fill",
            cor1: .red,
            cor2: .pink,
            conteudo: """
Human health is deeply connected to environmental health.

Polluted air increases respiratory diseases. Contaminated water spreads illness. Extreme heat raises mortality rates.

Access to green areas reduces stress, anxiety, and chronic disease risks.

Protecting nature means protecting ourselves.
"""
        ),
        
        Question(
            id: "amazon",
            titulo: "Amazon on Alert",
            icone: "leaf.arrow.circlepath",
            cor1: .green,
            cor2: .brown,
            conteudo: """
The Amazon rainforest is one of the most biodiverse ecosystems on Earth and a critical regulator of the global climate.

Deforestation, illegal mining, and land conversion threaten its survival.

The forest plays a vital role in carbon absorption and rainfall cycles across South America.

Protecting the Amazon means protecting the planet’s climate balance.
"""
        ),
        
        Question(
            id: "cerrado",
            titulo: "Cerrado Under Threat",
            icone: "sun.max.fill",
            cor1: .orange,
            cor2: .brown,
            conteudo: """
The Cerrado is Brazil’s savanna and one of the most biodiverse regions in the world.

It is heavily threatened by agribusiness expansion and deforestation.

The Cerrado is essential for water security, as it feeds major river basins across the country.

Its destruction affects biodiversity, climate, and future generations.
"""
        ),
        
        Question(
            id: "pantanal",
            titulo: "Pantanal in Flames",
            icone: "flame.circle.fill",
            cor1: .orange,
            cor2: .red,
            conteudo: """
The Pantanal is the world’s largest tropical wetland and home to extraordinary wildlife.

Climate change, drought, and human activity have intensified wildfires in the region.

Fires destroy habitats, threaten species, and disrupt local communities.

Protecting wetlands is essential for biodiversity and climate resilience.
"""
        ),
        
        // ÚLTIMO LUGAR: Architecture and Urbanism
        Question(
            id: "architecture",
            titulo: "Architecture and Shadows",
            icone: "building.2.fill",
            cor1: .indigo,
            cor2: .gray,
            conteudo: """
Modern urbanism often prioritizes aesthetics and "status" plants over ecological function. Many cities are designed as concrete deserts where shadows are undervalued.

Architectural shadows and tree canopies are essential for thermal comfort. Large leafy trees can reduce local temperatures by up to 8°C. However, urban planning often chooses small, exotic, or ornamental plants that offer no shade but demand high maintenance.

We value plants for their appearance while ignoring their role as natural air conditioners. A city that doesn't value shadow is a city that chooses heat and discomfort over health.

Urbanism must evolve to prioritize climate cooling and native shade over visual status.
"""
        )
        
    ]
}
