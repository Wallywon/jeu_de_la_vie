extends Area2D

var next_state: bool = false
var alive: bool = false
var timer: Timer
var max_neighbours : int = 3

# Cellule (Area2D)
func _ready():
	timer = Timer.new()
	timer.name = "Timer"                   
	var parent_node = get_parent()  
	timer.wait_time = parent_node.time_timer 
	timer.autostart = true
	timer.one_shot = false
	timer.connect("timeout", Callable(self, "_on_timer_timeout"))
	add_child(timer)


func set_alive(state: bool):
	alive = state
	next_state = state
	visible = state

func check_neighbours():
	var neighbours = get_overlapping_areas()
	var visible_count = 0

	for neighbour in neighbours:
		if neighbour != self and neighbour.visible:
			visible_count += 1
			
	var parent_node = get_parent()  # Node2D
	var max_neigh = parent_node.max_neighbours
	
	if alive:
		if visible_count < 2 or visible_count > max_neigh:
			next_state = false
	else:
		if visible_count == 3:
			next_state = true

# Applique l'état calculé
func apply_state():
	alive = next_state
	visible = alive

func _on_timer_timeout():
	apply_state()
	check_neighbours()
	
