extends Control

@onready var video = $VideoPlayer

func _ready():
	video.play()
	video.finished.connect(_on_video_finished)

func _on_video_finished():
	start_game()

func _process(delta):
	# Allow skip
	if Input.is_action_just_pressed("jump"):
		start_game()

func start_game():
	get_tree().change_scene_to_file("res://scenes/game.tscn")
