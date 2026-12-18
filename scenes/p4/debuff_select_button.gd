# Copyright 2025
# All rights reserved.
# This file is released under "GNU General Public License 3.0".
# Please see the LICENSE file that should have been included as part of this package.

extends OptionButton

const CrystalTime = preload("res://scenes/p4/sequences/crystal_time_seq.gd")
@onready var marker_select: OptionButton = get_node_or_null("../MarkerSelectButton")

func _ready() -> void:
	self.selected = Global.p4_ct_selected_debuff
	if !marker_select:
		return
	marker_select.selected = Global.p4_ct_selected_marker
	marker_select.item_selected.connect(_on_marker_selected)
	$"../StratSelectButton".item_selected.connect(_on_strat_selected)
	_on_strat_selected(SavedVariables.save_data["settings"]["p4_ct_strat"])


func _on_strat_selected(index: int) -> void:
	marker_select.visible = index == CrystalTime.Strat.TC
	if marker_select.visible and selected in [1, 2]:
		_on_marker_selected(0)


func _on_marker_selected(index: int) -> void:
	marker_select.selected = index
	Global.p4_ct_selected_marker = index
	if index > 0 and selected in [1, 2]:
		selected = 0
		Global.p4_ct_selected_debuff = 0


func _on_item_selected(index: int) -> void:
	Global.p4_ct_selected_debuff = index
	if marker_select and marker_select.visible and index in [1, 2]:
		_on_marker_selected(0)
