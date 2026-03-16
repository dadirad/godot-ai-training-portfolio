extends CharacterBody3D

func _ready() -> void:
	add_to_group("player")
	print("Player added to group: ", get_groups())
