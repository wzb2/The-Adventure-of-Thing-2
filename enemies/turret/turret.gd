extends Enemy

@export var view_range: float = 90
@export var safe_distance: float = 40
@export var speed: float = 2
@export var damping: float = 0.97

@onready var shooty_thing: ShootyThing = $ShootyThing

var current_state: State = State.IDLE

enum State {IDLE, STILL, RUNNING}

func _physics_process(_delta: float) -> void:
	super._physics_process(_delta)
	
	match current_state:
		State.IDLE:
			shooty_thing.shooting = false
			if global_position.distance_to(player.global_position) < view_range:
				if can_see_player():
					shooty_thing.shooting = true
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
	move_and_bounce()
