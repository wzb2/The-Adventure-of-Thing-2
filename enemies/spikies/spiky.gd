extends ContactMeleeEnemy

@export var notice_range: float = 75
@export var follow_range: float = 75
@export var speed: float = 4
@export var damping: float = 0.8

var current_state: State = State.IDLE

enum State {IDLE, FOLLOWING}

func _physics_process(_delta: float) -> void:
	super._physics_process(_delta)
	
	match current_state:
		State.IDLE:
			if global_position.distance_to(player.global_position) < notice_range:
				if can_see_player():
					current_state = State.FOLLOWING
					
		State.FOLLOWING:
			velocity += global_position.direction_to(player.global_position) * speed
			if global_position.distance_to(player.global_position) > follow_range:
				current_state = State.IDLE
	
	velocity *= damping
	move_and_bounce()
