extends Area3D

# The NPC this sensor belongs to
var npc: CharacterBody3D

func _ready() -> void:
	# Walk up the tree to find the parent NPC
	npc = get_parent()
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node3D) -> void:
	# Only react to the player (tag your player node with group "player")
	if body.is_in_group("player"):
		npc.on_player_detected(body)

func _on_body_exited(body: Node3D) -> void:
	if body.is_in_group("player"):
		npc.on_player_lost()
