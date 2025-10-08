extends Node2D

var cell_scene = preload("res://cellule.tscn")
var row_count : int =40
var column_count : int = 40
var cell_width: int = 10
var max_neighbours : int = 3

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
	print("Max voisins modifié à 2")

func _on_button_max_3_pressed() -> void:
	max_neighbours = 3
	print("Max voisins modifié à 3")


func _on_button_max_4_pressed() -> void:
	max_neighbours = 4
	print("Max voisins modifié à 4")


func _on_button_max_5_pressed() -> void:
	max_neighbours = 5
	print("Max voisins modifié à 5")
