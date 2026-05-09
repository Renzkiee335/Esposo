extends CanvasLayer

signal start_game

func show_title() -> void:
	$MessageLabel.text = "Dodge the Creeps!"
	$MessageLabel.show()
	await get_tree().create_timer(1.5).timeout
	$StartButton.show()

func show_message(text: String) -> void:
	$MessageLabel.text = text
	$MessageLabel.show()
	$MessageTimer.start()

func show_game_over(score: int) -> void:
	show_message("Game Over!")
	await $MessageTimer.timeout
	$MessageLabel.text = "Dodge the Creeps!"
	$MessageLabel.show()
	await get_tree().create_timer(1.0).timeout
	$ScoreLabel.text = "Score: %d" % score
	$StartButton.show()

func update_score(score: int) -> void:
	$ScoreLabel.text = "Score: %d" % score

func _on_start_button_pressed() -> void:
	$StartButton.hide()
	$MessageLabel.hide()
	start_game.emit()

func _on_message_timer_timeout() -> void:
	$MessageLabel.hide()
