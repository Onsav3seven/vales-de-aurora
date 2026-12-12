# Weather study architecture
```mermaid
flowchart LR
  Demo[Minimal main scene] --> Weather[Original weather controller]
  Weather --> Rain[MultiMesh rain streaks]
  Weather --> Sky[Sky shader]
  Weather --> Light[Environment fog / sun / ambient light]
```
The wrapper supplies camera, environment and directional light. A seeded generator produces 420 rain positions, and the controller updates only visible instances. The demonstration accelerates time fourfold. Full-game NPC, combat and interaction systems are outside this standalone sample.
