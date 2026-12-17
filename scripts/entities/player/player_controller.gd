extends CharacterBody3D

enum PlayerState {

	BASIC_MOVEMENT,
	SLIDE

}

const GRAVITY: float = -25.81

@onready var head_instance: Node3D = $Head

var basic_movement_velocity: float = 8.0
var jump_strength: float = 10.0
var acceleration: float = 80.0

var mouse_sensitivity: float = 0.2

var current_state: PlayerState = PlayerState.BASIC_MOVEMENT

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _unhandled_input(event: InputEvent) -> void:

	if event is InputEventMouseMotion:

		self.rotation.y -= deg_to_rad(event.relative.x * mouse_sensitivity)

		head_instance.rotation.x = clampf(head_instance.rotation.x + deg_to_rad(-event.relative.y * mouse_sensitivity), deg_to_rad(-70), deg_to_rad(80))

func _physics_process(delta: float) -> void:

	if not is_on_floor():

		velocity.y += GRAVITY * delta

	elif is_on_floor() and Input.is_action_pressed("movement_jump"):

		velocity.y = jump_strength

	match(current_state):

		PlayerState.BASIC_MOVEMENT:

			var input_direction: Vector2 = Input.get_vector("movement_left", "movement_right", "movement_forward", "movement_back")

			var lateral_direction: Vector3 = transform.basis.x * input_direction.x
			var longitudinal_direction: Vector3 = transform.basis.z * input_direction.y

			var movement_direction: Vector3 = lateral_direction + longitudinal_direction

			var target_velocity: Vector3 = Vector3.ZERO

			target_velocity.x = movement_direction.x * basic_movement_velocity
			target_velocity.z = movement_direction.z * basic_movement_velocity

			var horizontal_velocity: Vector3 = Vector3(velocity.x, 0, velocity.z)

			var new_velocity: Vector3 = horizontal_velocity.move_toward(target_velocity, acceleration * delta)

			velocity.x = new_velocity.x
			velocity.z = new_velocity.z

			if is_on_floor and Input.is_action_pressed("movement_slide"):

				current_state = PlayerState.SLIDE

		PlayerState.SLIDE:

			if Input.is_action_just_released("movement_slide"):

				current_state = PlayerState.BASIC_MOVEMENT

			pass

	move_and_slide()
