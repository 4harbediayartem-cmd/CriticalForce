extends CharacterBody3D

@export var move_speed: float = 2.0

var target: Node3D

func _ready():
    add_to_group("bots")

func _physics_process(delta):
    if not is_instance_valid(target):
        target = get_tree().get_first_node_in_group("player")
        return

    var direction = target.global_position - global_position
    direction.y = 0

    if direction.length() > 1.5:
        velocity.x = direction.normalized().x * move_speed
        velocity.z = direction.normalized().z * move_speed
    else:
        velocity.x = 0
        velocity.z = 0

    move_and_slide()
