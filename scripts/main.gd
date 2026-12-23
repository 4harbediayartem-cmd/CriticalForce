extends Node3D

var player
var bots = []
var score = 0
var round_number = 1

func _ready():
    create_arena()
    create_player()
    create_hud()

func create_arena():
    var floor = MeshInstance3D.new()
    var mesh = BoxMesh.new()
    mesh.size = Vector3(40, 1, 40)
    floor.mesh = mesh
    floor.position.y = -0.5
    add_child(floor)

    var material = StandardMaterial3D.new()
    material.albedo_color = Color(0.65, 0.55, 0.4)
    floor.material_override = material

func create_player():
    player = CharacterBody3D.new()
    player.name = "Player"
    player.position = Vector3(0, 1, 5)
    add_child(player)

    var camera = Camera3D.new()
    camera.position.y = 0.6
    camera.current = true
    player.add_child(camera)

func create_hud():
    var hud = CanvasLayer.new()
    add_child(hud)

    var label = Label.new()
    label.text = "CRITICAL FORCE | TRAINING"
    label.position = Vector2(20, 20)
    label.add_theme_font_size_override("font_size", 24)
    hud.add_child(label)
