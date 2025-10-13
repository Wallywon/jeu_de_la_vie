extends Node2D

var cell_scene = preload("res://cellule.tscn")
var row_count : int =40
var column_count : int = 40
var cell_width: int = 10
var max_neighbours : int = 3
var min_neighbours : int = 2
var time_timer : float =0.1

func _ready():
	var rng = RandomNumberGenerator.new()

	for column in range(column_count):
		for row in range(row_count):
			
			var cell = cell_scene.instantiate()
			add_child(cell)
			cell.position = Vector2(column * cell_width, row * cell_width)
			var alive = rng.randi_range(0, 1) == 1
			cell.set_alive(alive)

func _on_button_max_2_pressed() -> void:
	max_neighbours = 2

func _on_button_max_3_pressed() -> void:
	max_neighbours = 3

func _on_button_max_4_pressed() -> void:
	max_neighbours = 4

func _on_button_max_5_pressed() -> void:
	max_neighbours = 5
	
	
func _on_button_min_2_pressed() -> void:
	min_neighbours=2

func _on_button_min_3_pressed() -> void:
	min_neighbours=3

func _on_button_min_4_pressed() -> void:
	min_neighbours=4
	
func _on_button_min_5_pressed() -> void:
	min_neighbours=5

func _on_h_slider_value_changed(value: float) -> void:
	set_time_timer(value)

func set_time_timer(new_value):
	time_timer = new_value
	for cell in get_children():
		if cell is Area2D and cell.has_node("Timer"):
			cell.timer.wait_time = time_timer


func _on_bouton_relancer_pressed() -> void:
	var rng = RandomNumberGenerator.new()
	for cell in get_children():
		if cell is Area2D:
			var alive = rng.randi_range(0, 1) == 1
			cell.set_alive(alive)
			cell.next_state=false
