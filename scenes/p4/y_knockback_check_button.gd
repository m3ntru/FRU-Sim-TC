# Copyright 2025
# All rights reserved.
# This file is released under "GNU General Public License 3.0".
# Please see the LICENSE file that should have been included as part of this package.

extends CheckButton

const CrystalTime = preload("res://scenes/p4/sequences/crystal_time_seq.gd")


func _ready() -> void:
	$"../StratSelectButton".item_selected.connect(_on_strat_selected)
	_on_strat_selected(SavedVariables.save_data["settings"]["p4_ct_strat"])


func _on_strat_selected(strat: int) -> void:
	disabled = strat == CrystalTime.Strat.TC
	button_pressed = disabled or SavedVariables.save_data["settings"]["p4_y_knockback"]


func _on_pressed() -> void:
	GameEvents.emit_variable_saved("settings", "p4_y_knockback", button_pressed)
