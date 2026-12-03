extends Node3D

@onready var character:CharacterBody3D = $CharacterBody3D
@export var speed: int = 20


func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	var inputDir:Vector2 = Input.get_vector("ui_left","ui_right","ui_up","ui_down")
	var direction = inputDir.normalized()*20
	print(direction)
	character.velocity = Vector3(direction.x,0,direction.y)
	character.move_and_slide()
