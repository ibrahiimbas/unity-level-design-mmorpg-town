# Stylized MMORPG Town Hub
## Unity Level Design Project by İbrahim Emre Baş


A stylized medieval fantasy town environment designed and developed in Unity, inspired by the visual language of World of Warcraft.

This project focuses on environmental storytelling, player flow, spatial layout, visual composition, and technical optimization, combining a functional MMORPG town with a scenic and exploration-oriented environment.

## Project Overview

- **Engine:** Unity 6
- **Unity Version:** 6000.3.11f1
- **Genre:** MMORPG / Fantasy
- **Focus:** Level Design, Environment Design, Player Flow, Optimization
- **Visual Style:** Stylized Hand-Painted Fantasy

## World & Level Design

The town is built within a valley, bordered by towering rocky cliffs on one side and partially ruined defensive walls on the others.

A river flows down from the surrounding cliffs, passing through the settlement before descending into the valley below through a waterfall. The central square features a large monument and surrounding trees, creating a recognizable landmark visible from multiple areas of the town.

Two main exits connect the settlement to outdoor hunting grounds through winding paths, establishing a clear transition between the safe town environment and the surrounding wilderness.

The eastern and western boundaries feature noticeable environmental and terrain variations. The western outskirts gradually transition into a reddish landscape with dead trees and more desolate vegetation, reinforcing the feeling that the town lies near the edge of a larger world.

## Level Design Requirements & Implemented Features

This town hub level was designed and built to fulfill specific gameplay, navigation, and spatial flow requirements for an MMORPG environment. Below is the breakdown of the core elements integrated into the level:

| Element | Count | Design Goal & Implementation |
| :--- | :---: | :--- |
| **Central Square** | 1 | The heart of the town; a spacious open hub designed to comfortably accommodate **100+ players** without congestion. |
| **Primary Landmark** | 1 | A **monumental statue** serving as a central focal point, visible from all corners of the town to ensure intuitive spatial orientation and wayfinding. |
| **Teleport / Spawn Point** | 1 | The initial player entry point, positioned with clear **sightlines** overlooking the central square and primary service NPCs. |
| **Service NPC Stations** | 6 | Dedicated, easily accessible hubs for core gameplay vendors: **Weapon Smith, Armorer, Alchemist (Potion Vendor), Storage/Bank, Blacksmith (Item Upgrade), and Quest Giver**. |
| **The Inn / Tavern** | 1 | The sole enterable building in the town, featuring a functional interior layout complete with a bar counter and seating areas. |
| **Town Exits** | 2 | Two distinct gates positioned at the **East and West** sides of the town, opening out toward surrounding hunting/combat zones. |
| **River, Waterfall & Bridge** | 1 | A dynamic stream of water originates from a waterfall in the northern cliffs, flows past the town—bypassing the central square—like a river, and cascades down from the southern cliffs into the valley below; spanning this flow are two bridges, both fully accessible for crossing. |
| **Alleyways / Side Streets** | Multiple | Interconnected backstreets that encourage exploration beyond the main square while maintaining smooth flow (zero dead-ends). |



## Player Flow & Layout

The layout was designed to support intuitive navigation and convenient access to essential gameplay locations.

The player starts near a teleport platform, facing the surrounding cliffs. A quest giver and notice board are positioned nearby, allowing the player to quickly acquire objectives before returning toward the central square.

Main shops, service NPCs, and important points of interest are placed around the square or within clear sight of it, minimizing unnecessary travel while maintaining a natural town layout.

Beyond its functional areas, the environment encourages players to explore and take in the scenery. The riverside park, waterfall, valley views, and surrounding architecture provide visual interest and opportunities for relaxed exploration between gameplay activities.

## Gameplay & Camera Systems

The environment supports a traditional third-person gameplay perspective, alongside an alternative elevated camera mode that provides a wider, near top-down view.

The additional camera mode allows players to rotate and reset the camera independently, offering a different way to navigate and experience the environment.

A simple day and night toggle is also implemented to demonstrate how lighting conditions can change the atmosphere of the level.

### Controls

Built on top of Unity's **Starter Assets - Third Person Character Controller** for core movement, with custom-scripted camera and lighting features added to inspect the level's layout and sightlines:

| Key / Input | Action |
| :--- | :--- |
| **W, A, S, D** | Move Character *(Starter Assets)* |
| **Mouse** | Look / Orbit Camera *(Starter Assets)* |
| **Shift / Space** | Sprint / Jump *(Starter Assets)* |
| **C** | Switch Camera Mode (Third-Person ↔ Elevated Overview) *(Custom)* |
| **E / Q** | Rotate Elevated Camera *(Custom)* |
| **R** | Reset Elevated Camera *(Custom)* |
| **F** | Toggle Day / Night Lighting *(Custom)* |

### Performance & Technical Requirements

The level was developed with specific performance and scene organization requirements in mind, aiming to maintain stable performance on mid-range hardware.

- **Performance Target:** A target of 60 FPS in the central town square on mid-range PCs, such as those equipped with a GTX 1060 or RX 580.
- **LOD & GPU Instancing:** LOD Groups and GPU Instancing were utilized for repeated objects, particularly vegetation, to reduce rendering overhead.
- **Occlusion Culling:** Implemented to prevent unnecessary rendering of objects hidden from the camera.
- **Collider Optimization:** Simplified collision geometry was used wherever possible to reduce physics overhead.
- **Scene Hierarchy:** The scene was organized into logical groups, including Terrain, Buildings, Props, Vegetation, Lighting, and Markers, ensuring a clean and maintainable project structure.

Optimization was approached with the specified hardware and performance targets in mind, while balancing visual quality and scene complexity.

The playable town occupies approximately 200 × 200 units within a 512 × 512 terrain, with a 1.8-meter reference capsule used to establish player scale.

## Visual Showcase

<details>
<summary><b>🖼️ Click to expand full screenshot gallery (21 Images)</b></summary>
<br>

### Screenshots

| **Central Square & Statue** | **Teleport Spawn Sightline** |
| :---: | :---: |
| <img src="https://github.com/user-attachments/assets/0c0997d2-02a9-4672-a6df-b948dcadd039"  width="400"> | <img  src="https://github.com/user-attachments/assets/45d6729c-a1a9-4507-bde9-d4c4dcbda641" width="400"> |
| **Central Square & Statue (Night)** | **The Inn** |
| <img src="https://github.com/user-attachments/assets/f298825f-1c94-458b-b807-704901156f50"  width="400"> | <img  src="https://github.com/user-attachments/assets/21ad8eed-2c16-4b6f-bbc5-062279619a3a" width="400"> |
| **Birdeye View Day** | **Birdeye View Night** |
| <img src="https://github.com/user-attachments/assets/0c12a0fa-6c17-4fad-83ec-7ed6ef115bf8"  width="400"> | <img   src="https://github.com/user-attachments/assets/038c7c3d-0944-4e80-9349-15b343117805" width="400"> |
| **Alchemist Day** | **Alchemist Night** |
| <img src="https://github.com/user-attachments/assets/030fe39f-2b3b-4059-ad78-14b27bb63f06" width="400"> | <img src="https://github.com/user-attachments/assets/4791a251-5f63-4fac-9541-2a68933aca63" width="400"> |
| **River** | **Editor View 1** |
| <img  src="https://github.com/user-attachments/assets/fdc7996b-f62d-4db4-afcf-fcf0712907e8" width="400"> | <img src="https://github.com/user-attachments/assets/c49a5884-2406-40f5-88c0-329d1951c473"  width="400"> |
| **Editor View 2** | **Editor View 3** |
| <img  src="https://github.com/user-attachments/assets/34e03a60-f18d-4f15-b045-2a14983b56cd" width="400"> | <img  src="https://github.com/user-attachments/assets/7b021a5a-92d0-421b-a867-d6912e68c0bb"  width="400"> |
| **Entrance East** | **Entrance West** |
| <img  src="https://github.com/user-attachments/assets/fd2db3bd-d8f0-43f2-bf6a-9ffbb4dbf18c" width="400"> | <img src="https://github.com/user-attachments/assets/3f423953-1eb1-4705-a3b9-1219f5c323c5" width="400"> |
| **Level Border West** | **Level Border East** |
| <img  src="https://github.com/user-attachments/assets/7b62c311-5911-4f3b-ba50-2de6b193f8c7" width="400"> | <img src="https://github.com/user-attachments/assets/0383984b-0406-4f95-a12d-8af9f3cd9f71" width="400"> |
| **West Path Day** | **West Path Night** |
| <img  src="https://github.com/user-attachments/assets/beede491-aeb2-4e21-98ce-a0f25fa97ed6"  width="400"> | <img  src="https://github.com/user-attachments/assets/8bf51e6f-93f3-4106-a550-555e07aad26a" width="400"> |
| **Border West Night** | **South View** |
| <img src="https://github.com/user-attachments/assets/879b6d70-5370-486e-993d-abb74dc950d1"  width="400"> | <img  src="https://github.com/user-attachments/assets/3ee66096-d8dd-4f7b-a236-ad575d5041c2" width="400"> |




### Map

![Map](https://github.com/user-attachments/assets/a6ad127d-8f1d-4a9b-8c39-e55cdcbf0272)

</details>

## Development Process

The project was developed through an iterative workflow, beginning with reference research and layout planning, followed by terrain shaping, blockout, asset integration, environment detailing, gameplay setup, and optimization.

Layout adjustments were made during development to improve the spatial arrangement and overall flow of the town.

Optimization remained an ongoing process throughout the project, with additional opportunities for visual refinement and performance improvements identified during the final stages.

## Assets & Credits

The project was developed within a tight one-week timeframe. To meet the deadline while focusing on level design, environment composition, and gameplay functionality, I used existing third-party assets rather than creating all models and textures from scratch.

All assets are credited below, with links to their original sources and creators.

### Environment & Nature

- [Medieval Stylized Little Town](https://alefrandev.itch.io/medieval-stylized-assets-littletown) — AlefranDev
- [Stylized Textures](https://freestylized.com/all-textures/) — FreeStylized
- [Stylized Grass & Dirt](https://juliovii.itch.io/ftpgrass-dirt) — JulioVII
- [Stylized Material](https://www.materialmaker.org/material?id=615)
- [Stylized Nature MegaKit](https://quaternius.com/packs/stylizednaturemegakit.html) — Quaternius
- [Ultimate Stylized Nature Pack](https://quaternius.com/packs/ultimatestylizednature.html) — Quaternius
- [Modular Fantasy House](https://sketchfab.com/3d-models/modular-fantasy-house-819edb312ab04e2881f0292065995543) — sharkie3D
- [WIP Cabana Horda (WoW)](https://sketchfab.com/3d-models/wip-cabana-horda-wow-f15a200f59a54eb1b044f5134f63249c) — Azulus
- [Ancient Ruins](https://sketchfab.com/3d-models/ancient-ruins-105c85f4668245208fe71cac4861cf8c) — Maksim Batyrev

### Buildings & Structures

- [Town Hall](https://sketchfab.com/3d-models/town-hall-3128ee34c658466ba00699959459eb2e) — Bradobrey
- [ORC TOWER](https://www.cgtrader.com/free-3d-models/watercraft/other/orc-tower-f04856a8-1e4a-4910-b3e7-b8269f8540bd)
- [Windmill Stylized](https://sketchfab.com/3d-models/windmill-stylized-a7780e3667954bbf97bb619cb8a3e272) — _Alexandr
- [Low Poly Hand Painted Dungeon Arch](https://sketchfab.com/3d-models/low-poly-hand-painted-dungeon-arch-0040f94c8efd43639d8010874e4fefb6) — BitGem
- [Norman Blacksmith Diorama](https://sketchfab.com/3d-models/norman-blacksmith-diorama-bddcf0df1fe340568caa39725905d39a) — CalebCaliber
- [The Blacksmith's](https://sketchfab.com/3d-models/the-blacksmiths-d93444656b204ddd8270b9a9be0d99ec) — Aartee
- [Warehouse - Blacksmith's Workshop Assets](https://sketchfab.com/3d-models/werehouse-blacksmiths-workshop-assets-eeb764ec7e0a4abbb30d78375119c4f1) — Kyan0s

### Props & Decorations

- [Dwarf's Statue](https://sketchfab.com/3d-models/dwarfs-statue-54bfc8e0989e4f3fad72ed380e7f36ed)
- [Notice Board Low-Poly](https://sketchfab.com/3d-models/notice-board-low-poly-c7253f06bb8c49b0afcd60a509a8240c) — Viktor_
- [Stylized Fountain](https://sketchfab.com/3d-models/stylized-fountain-3dex-tutorial-1b88af909c6d4862a268823d0b0f1eed) — Hermi Marske
- [Portal](https://sketchfab.com/3d-models/portal-3279b8d99fe244059c40a66e8aa39590) — DJMaesen
- [Medieval Fantasy Signs](https://sketchfab.com/3d-models/medieval-fantasy-signs-979b70aa0ea44afca59290210290c9ab) — Logan S.
- [Fire-Branded Ogre](https://sketchfab.com/3d-models/fire-branded-ogre-39cbab6fbaf14ccc87444e06695a1a35) — ribtibs
- [Potion Bottle Pack - Hand-Painted Props](https://sketchfab.com/3d-models/potion-bottle-pack-hand-painted-props-4eac61bd39354aed9a8b716dae7f25f7) — Breana Wright
- [Fantasy Helmet Low Poly](https://sketchfab.com/3d-models/fantasy-helmet-low-poly-ecc1611f5087463995e20b36e58d4e01) — badbanshee

### Tools

- [Unity Mesh Simplifier](https://github.com/Whinarn/UnityMeshSimplifier) — Used for generating additional LOD levels for assets without predefined LOD meshes.


## Project Goals

This project explores how a functional MMORPG settlement can be designed to balance navigation, gameplay convenience, environmental storytelling, and visual appeal while maintaining a structured and performance-conscious Unity scene.

