extends Control


enum GameState {
	TITLE,
	PLAYING,
	RESULTS
}


var state := GameState.TITLE

var score: int = 0
var session_high_score: int = 0
var session_scores: Array[int] = []


@onready var title_screen: Control = $TitleScreen
@onready var game_hud: Control = $GameHUD

@onready var button_center: CenterContainer = $ButtonCenter
@onready var tap_button: TextureButton = $ButtonCenter/TapButton

@onready var score_label: Label = $GameHUD/ScoreLabel
@onready var time_label: Label = $GameHUD/TimeLabel
@onready var high_score_label: Label = $GameHUD/HighScoreLabel

@onready var results_screen: CenterContainer = $ResultsScreen
@onready var result_label: Label = $ResultsScreen/ResultPanel/VBoxContainer/ResultLabel
@onready var high_scores_label: Label = $ResultsScreen/ResultPanel/VBoxContainer/HighScoresLabel

@onready var game_timer: Timer = $GameTimer

func _ready() -> void:
	show_title_screen()

func show_title_screen() -> void:
	state = GameState.TITLE
	
	game_timer.stop()
	
	title_screen.show()
	game_hud.hide()
	results_screen.hide()
	
	button_center.show()
	tap_button.disabled = false


func _on_tap_button_button_down() -> void:
	match state:
		GameState.TITLE:
			start_game()

		GameState.PLAYING:
			add_point()

func start_game() -> void:
	state = GameState.PLAYING

	score = 0

	title_screen.hide()
	results_screen.hide()
	game_hud.show()

	button_center.show()
	tap_button.disabled = false

	update_score_display()

	time_label.text = "TIME: 60"

	game_timer.start(60.0)
	
func add_point() -> void:
	score += 1

	if score > session_high_score:
		session_high_score = score

	update_score_display()
	
func update_score_display() -> void:
	score_label.text = "SCORE: %d" % score
	high_score_label.text = "BEST: %d" % session_high_score
