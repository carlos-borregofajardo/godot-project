
extends Node

@export var initial_state: State

var current_state: State
var states: Dictionary = {}


func _ready() -> void:
	for child in get_children():
		if child is State:
			states[child.name.to_lower()] = child
			child.slime = get_parent() as CharacterBody2D
			child.finished.connect(_transition_to)

	current_state = initial_state
	current_state.enter()


func _physics_process(delta: float) -> void:
	if current_state:
		current_state.physics_update(delta)


func _transition_to(next_state: String) -> void:

	var new_state: State = states.get(next_state.to_lower())

	if new_state == null:
		print("ERROR: Estado no encontrado")
		return
	current_state.exit()
	current_state = new_state
	current_state.enter()
