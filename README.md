# Stylized MMORPG Town | Unity Level Design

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

| Key | Action |
| --- | --- |
| C | Switch Camera Mode |
| E / Q | Rotate Elevated Camera |
| R | Reset Elevated Camera |
| F | Toggle Day / Night |

## Technical Implementation & Optimization

Performance and scene organization were considered throughout the development process.

- **LOD Optimization:** Generated and implemented additional LOD levels for assets that did not include predefined LOD meshes, using Unity Mesh Simplifier.
- **GPU Instancing:** Enabled GPU Instancing for compatible materials used by repeated objects, particularly vegetation.
- **Occlusion Culling:** Implemented occlusion culling to reduce the rendering of objects hidden from the camera.
- **Collider Optimization:** Used simple colliders, primarily Box Colliders, wherever possible to reduce unnecessary collision complexity.
- **Scene Hierarchy:** Organized the scene into structured groups, including Terrain, Buildings, Props, Vegetation, Lighting, Markers, GameManager, and References.

The playable town occupies approximately 200 × 200 units within a 512 × 512 terrain, with a 1.8-meter reference capsule used to establish player scale.

## Visual Showcase

### Town Overview

![Town Overview](Screenshots/town_overview.png)

### Central Square & Landmark

![Central Square](Screenshots/central_square.png)

### Riverside & Waterfall

![Riverside](Screenshots/riverside.png)

### Environmental Transition

![Western Outskirts](Screenshots/western_outskirts.png)

### Top-Down Level Layout

![Level Layout](Screenshots/level_layout.png)

## Development Process

The project was developed through an iterative workflow, beginning with reference research and layout planning, followed by terrain shaping, blockout, asset integration, environment detailing, gameplay setup, and optimization.

Layout adjustments were made during development to improve the spatial arrangement and overall flow of the town.

Optimization remained an ongoing process throughout the project, with additional opportunities for visual refinement and performance improvements identified during the final stages.

## Assets & Credits

This environment was created using third-party stylized and hand-painted assets.

All original asset creators and sources are credited below.

- Medieval Stylized Little Town — AlefranDev
- Stylized Textures — FreeStylized
- Dwarf's Statue
- ORC TOWER
- Stylized Grass & Dirt — JulioVII
- Stylized Material
- Quaternius Stylized Nature MegaKit
- Quaternius Ultimate Stylized Nature Pack
- Modular Fantasy House — sharkie3D
- WIP Cabana Horda (WoW) — Azulus
- Low Poly Hand Painted Dungeon Arch — BitGem
- Town Hall — Bradobrey
- Notice Board Low-Poly — Viktor_
- Stylized Fountain — Hermi Marske
- Windmill Stylized — _Alexandr
- Ancient Ruins — Maksim Batyrev
- Portal — DJMaesen
- Medieval Fantasy Signs — Logan S.
- The Blacksmith's — Aartee
- Fire-Branded Ogre — ribtibs
- Potion Bottle Pack — Breana Wright
- Norman Blacksmith Diorama — CalebCaliber
- Fantasy Helmet Low Poly — badbanshee
- Warehouse - Blacksmith's Workshop Assets — Kyan0s

## Project Goals

This project explores how a functional MMORPG settlement can be designed to balance navigation, gameplay convenience, environmental storytelling, and visual appeal while maintaining a structured and performance-conscious Unity scene.

