extends Node

@onready var gunshot_sfx: AudioStreamPlayer = $"../GUNSHOT_SFX"
@onready var reload_timer: Timer = $"../Camera/ReloadTime"
@onready var mag_label: Label = $"../Camera/CanvasLayer/Mag"

func _ready() -> void:
	reload_timer.timeout.connect(_on_reload_timeout)

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("LMB") and Global.bullets and !Global.is_talking:
		gunshot_sfx.play()

	if Input.is_action_just_pressed("reload"):
		reload()

	mag_label.text = "Bullets: " + str(Global.bullets) + "/" + str(Global.maxBullets)

func reload() -> void:
	if Global.bullets:
		Global.bullets = 1
	else:
		Global.bullets = 0
	reload_timer.start()

func _on_reload_timeout() -> void:
	Global.bullets = Global.maxBullets
