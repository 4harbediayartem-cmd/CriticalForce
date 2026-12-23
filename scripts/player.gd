extends CharacterBody3D

@export var move_speed: float = 5.0
@export var mouse_sensitivity: float = 0.002

var gravity: float = 9.8
var camera: Camera3D

func _ready():
    camera = get_node_or_null("Camera3D")
    if camera == null:
        camera = Camera3D.new()
        camera.name = "Camera3D"
        camera.position.y = 0.6
        add_child(camera)
    camera.current = true

func _physics_process(delta):
    if not is_on_floor():
        velocity.y -= gravity * delta

    var input_dir = Vector2.ZERO
    input_dir.x = Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
    input_dir.y = Input.get_action_strength("move_back") - Input.get_action_strength("move_forward")

    var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
    velocity.x = direction.x * move_speed
    velocity.z = direction.z * move_speed

    move_and_slide()
