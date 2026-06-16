extends Enemy

@export var view_range: float = 75
@export var safe_distance: float = 30
@export var speed: float = 4
@export var damping: float = 0.8

var current_state: State = State.IDLE

enum State {IDLE, STILL, RUNNING}

func _physics_process(_delta: float) -> void:
	super._physics_process(_delta)
	
	match current_state:
		State.IDLE:
			if global_position.distance_to(player.global_position) < view_range:
				if can_see_player():
					current_state = State.STILL
					
		State.STILL:
			if global_position.distance_to(player.global_position) < safe_distance:
				current_state = State.RUNNING
			elif global_position.distance_to(player.global_position) > view_range:
				current_state = State.IDLE
				
		State.RUNNING:
			velocity += -global_position.direction_to(player.global_position) * speed
			if global_position.distance_to(player.global_position) > safe_distance:
				current_state = State.STILL
	
	
	velocity *= damping
	move_and_slide()
