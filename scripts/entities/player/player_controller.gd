extends CharacterBody3D

@onready var head_instance: Node3D = $Head

var mouse_sensitivity: float = 0.2

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _unhandled_input(event: InputEvent) -> void:

	if event is InputEventMouseMotion:

		self.rotation.y -= deg_to_rad(event.relative.x * mouse_sensitivity)

		head_instance.rotation.x = clampf(head_instance.rotation.x + deg_to_rad(-event.relative.y * mouse_sensitivity), deg_to_rad(-50), deg_to_rad(80))

func _physics_process(delta: float) -> void:

	var input_direction: Vector2 = Input.get_vector("movement_forward", "movement_back", "movement_left", "movement_right")

	print(input_direction)
