extends CharacterBody2D

# Is process_mode: Pausable
const gravity: int = 750
const accel: int = 1000
const jump_strength: int = 450

@export var jump:GUIDEAction # Bound to Space key on gameplay_layer

func _ready() -> void:
	jump.just_triggered.connect(on_jump_just_triggered)
	
func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y = move_toward(velocity.y, gravity, accel * delta)
	move_and_slide()

func on_jump_just_triggered() -> void:
	velocity.y = -jump_strength
