extends Node3D
# No logic needed — this is just a position in 3D space.
# Add a MeshInstance3D child (small sphere) so you can see it in the editor.
# Hide the mesh at runtime by calling $MeshInstance3D.visible = false in _ready()
```

---

**Scene setup checklist in the Godot editor**
```
World (Node3D)
├── NavigationRegion3D          ← bake your navmesh here
│   └── MeshInstance3D          ← your floor/terrain
├── NPC (CharacterBody3D)       ← attach npc_patrol.gd
│   ├── CollisionShape3D
│   ├── MeshInstance3D          ← your guard model or placeholder capsule
│   ├── NavigationAgent3D
│   ├── DetectionZone (Area3D)  ← attach detection_zone.gd
│   │   └── CollisionShape3D   ← sphere shape, radius ~8 units
│   └── StateLabel (Label3D)    ← optional, shows current state
├── Waypoint1 (Node3D)          ← attach waypoint.gd
├── Waypoint2 (Node3D)
├── Waypoint3 (Node3D)
└── Player (CharacterBody3D)    ← add to group "player"
