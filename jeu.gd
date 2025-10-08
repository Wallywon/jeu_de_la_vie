extends Node2D
var cell_scene = preload("res://cellule.tscn")
var row_count : int = 45
var column_count : int = 80
var cell_width: int = 15

var cell_matrix: Array = []
var previous_cell_states: Array = []

func _ready():
	var rng = RandomNumberGenerator.new()
	for column in range(column_count):
		cell_matrix.push_back([])
		previous_cell_states.push_back([])
		for row in range(row_count):
			var cell = cell_scene.instantiate()
			self.add_child(cell)
			cell.position = Vector2(column * cell_width, row * cell_width)
			
			# random init
			if rng.randi_range(0,1) or is_edge(column, row):
				cell.visible = false
				previous_cell_states[column].push_back(false)
			else:
				cell.visible = true
				previous_cell_states[column].push_back(true)

			cell_matrix[column].push_back(cell)

func is_edge(column, row):
	return row == 0 or column == 0 or row == row_count-1 or column == column_count -1

func get_count_of_alive_neighbours(column, row):
	var count = 0
	for x in range(-1, 2):
		for y in range(-1, 2):
			if not (x == 0 and y == 0):
				var nx = column + x
				var ny = row + y
				if nx >= 0 and nx < column_count and ny >= 0 and ny < row_count:
					if previous_cell_states[nx][ny]:
						count += 1
	return count

func get_next_state(column, row):
	var current = previous_cell_states[column][row]
	var neighbours_alive = get_count_of_alive_neighbours(column, row)

	if current:
		return neighbours_alive == 2 or neighbours_alive == 3
	else:
		return neighbours_alive == 3

func _process(_delta):
	# save current state
	for column in range(column_count):
		for row in range(row_count):
			previous_cell_states[column][row] = cell_matrix[column][row].visible

	# update state
	for column in range(column_count):
		for row in range(row_count):
			if !is_edge(column, row):
				cell_matrix[column][row].visible = get_next_state(column, row)
