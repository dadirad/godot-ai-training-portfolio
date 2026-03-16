extends CharacterBody3D

enum State { IDLE, PATROL, ALERT, CHASE }

@export var move_speed: float = 3.0
@export var chase_speed: float = 6.0
@export var alert_duration: float = 4.0
@export var detection_radius: float = 5.0
@export var lose_radius: float = 8.0
@export var waypoints: Array[NodePath] = []

var current_state: State = State.PATROL
var current_waypoint_index: int = 0
var alert_timer: float = 0.0
var last_known_player_position: Vector3 = Vector3.ZERO
var player_ref: Node3D = null
var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")

func _ready() -> void:
	set_state(State.PATROL)

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= gravity * delta

	_check_player_distance()

	match current_state:
		State.IDLE:
			_process_idle(delta)
		State.PATROL:
			_process_patrol(delta)
		State.ALERT:
			_process_alert(delta)
		State.CHASE:
			_process_chase(delta)

	move_and_slide()

func _check_player_distance() -> void:
	var player = get_tree().get_first_node_in_group("player")
	if player == null:
		return
	var dist = global_position.distance_to(player.global_position)
	if current_state == State.PATROL or current_state == State.IDLE:
		if dist < detection_radius:
			on_player_detected(player)
	elif current_state == State.CHASE:
		if dist > lose_radius:
			on_player_lost()

func _process_idle(_delta: float) -> void:
	velocity.x = 0
	velocity.z = 0

func _process_patrol(_delta: float) -> void:
	if waypoints.is_empty():
		set_state(State.IDLE)
		return
	var target: Node3D = get_node(waypoints[current_waypoint_index])
	var direction = (target.global_position - global_position)
	direction.y = 0
	if direction.length() < 1.0:
		current_waypoint_index = (current_waypoint_index + 1) % waypoints.size()
	else:
		velocity.x = direction.normalized().x * move_speed
		velocity.z = direction.normalized().z * move_speed
		look_at(global_position + direction.normalized(), Vector3.UP)

func _process_alert(delta: float) -> void:
	var direction = (last_known_player_position - global_position)
	direction.y = 0
	if direction.length() > 1.0:
		velocity.x = direction.normalized().x * move_speed
		velocity.z = direction.normalized().z * move_speed
	else:
		velocity.x = 0
		velocity.z = 0
	alert_timer -= delta
	if alert_timer <= 0.0:
		set_state(State.PATROL)

func _process_chase(_delta: float) -> void:
	if player_ref == null:
		set_state(State.ALERT)
		return
	last_known_player_position = player_ref.global_position
	var direction = (player_ref.global_position - global_position)
	direction.y = 0
	if direction.length() > 2.0:
		velocity.x = direction.normalized().x * chase_speed
		velocity.z = direction.normalized().z * chase_speed
	else:
		velocity.x = 0
		velocity.z = 0

func set_state(new_state: State) -> void:
	current_state = new_state
	print("[NPC] State changed to: ", State.keys()[new_state])

func on_player_detected(player: Node3D) -> void:
	player_ref = player
	last_known_player_position = player.global_position
	set_state(State.CHASE)

func on_player_lost() -> void:
	player_ref = null
	alert_timer = alert_duration
	set_state(State.ALERT)
