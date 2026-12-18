# Copyright 2025
# All rights reserved.
# This file is released under "GNU General Public License 3.0".
# Please see the LICENSE file that should have been included as part of this package.

extends OptionButton

const Apoc = preload("res://scenes/p3/sequences/apoc_seq.gd")

func _ready() -> void:
	$"../StratSelectButton".item_selected.connect(_on_strat_selected)
	_on_strat_selected(SavedVariables.save_data["settings"]["p3_sa_strat"])


func _on_strat_selected(strat: int) -> void:
	disabled = strat in [Apoc.Strat.HR, Apoc.Strat.TC]
	selected = Apoc.Spread.PERMA if disabled else SavedVariables.save_data["settings"]["p3_sa_swap"]


func _on_item_selected(index: int) -> void:
	GameEvents.emit_variable_saved("settings", "p3_sa_swap", index)
