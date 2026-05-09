extends Node

@export var mob_scene: PackedScene
@export var player_frames: SpriteFrames
@export var mob_frames_array: Array[SpriteFrames] = []

var score: int = 0

func _ready() -> void:
	$Player.player_frames = player_frames
	$HUD.show_title()

func game_over() -> void:
	$ScoreTimer.stop()
	$MobTimer.stop()
	$HUD.show_game_over(score)
	$Player.hide()
	$Music.stop()
	$GameOver.play()
	for mob in get_tree().get_nodes_in_group("mobs"):
		mob.queue_free()

func new_game() -> void:
	score = 0
	$Player.start($StartPosition.position)
	$StartTimer.start()
	$Music.play()
	$HUD.update_score(score)
	$HUD.show_message("Get Ready!")

func _on_mob_timer_timeout() -> void:
	var mob: RigidBody2D = mob_scene.instantiate()
	var mob_spawn_location := $MobPath/MobSpawnLocation
	mob_spawn_location.progress_ratio = randf()

	var direction: float = mob_spawn_location.rotation + PI / 2.0
	direction += randf_range(-PI / 4.0, PI / 4.0)

	mob.position = mob_spawn_location.position
	mob.rotation = direction

	var velocity := Vector2(randf_range(150.0, 250.0), 0.0)
	mob.linear_velocity = velocity.rotated(direction)

	mob.add_to_group("mobs")
	add_child(mob)

func _on_score_timer_timeout() -> void:
	score += 1
	$HUD.update_score(score)

func _on_start_timer_timeout() -> void:
	$MobTimer.start()
	$ScoreTimer.start()

func _on_player_hit() -> void:
	game_over()
