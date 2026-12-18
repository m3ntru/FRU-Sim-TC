# Copyright 2025
# All rights reserved.
# This file is released under "GNU General Public License 3.0".
# Please see the LICENSE file that should have been included as part of this package.

## Lockon Controller
## Handles the loading and instantiation of lockon nodes.
## When adding a new lockon node:
##  - Add node to enums.
##  - Add res path and meta id#.
##  - Add meta id# to root node in new lockon scene.

# TODO: Add hide/show functionality here if we need in the future.

extends Node
class_name LockonController

enum {PS_CROSS, PS_CIRCLE, PS_SQUARE, PS_TRIANGLE,
	DEFAM, DIVEBOMB, DOOM, LC_1, LC_2, LC_3, LR_ORB,
	SPREAD_MARKER, GAZE, STACK_MARKER, CD_COG, SPREAD_MARKER_APOC, 
	ATTACK_1, ATTACK_2, ATTACK_3, ATTACK_4,
	STOP_1, STOP_2, LINK_1, LINK_2, LINK_3}

var res_paths := {
	PS_CROSS: "",
	PS_CIRCLE: "",
	PS_SQUARE: "",
	PS_TRIANGLE: "",
	DEFAM: "",
	DIVEBOMB: "",
	DOOM: "",
	LC_1: "",
	LC_2: "",
	LC_3: "",
	LR_ORB: "res://scenes/p2/lockon/lr_light_orb.tscn",
	SPREAD_MARKER: "res://scenes/p2/lockon/spread_marker.tscn",
	GAZE: "res://scenes/common/player_characters/lockon/gaze.tscn",
	STACK_MARKER: "res://scenes/common/player_characters/lockon/stack_marker.tscn",
	CD_COG: "res://scenes/p3/lockon/cd_cog.tscn",
	SPREAD_MARKER_APOC: "res://scenes/p3/lockon/spread_marker_apoc.tscn",
	ATTACK_1: "res://scenes/common/player_characters/lockon/target_markers/tar_1.tscn",
	ATTACK_2: "res://scenes/common/player_characters/lockon/target_markers/tar_2.tscn",
	ATTACK_3: "res://scenes/common/player_characters/lockon/target_markers/tar_3.tscn",
	ATTACK_4: "res://scenes/common/player_characters/lockon/target_markers/tar_4.tscn",
	STOP_1: "res://scenes/common/player_characters/lockon/target_markers/stop_1.tscn",
	STOP_2: "res://scenes/common/player_characters/lockon/target_markers/stop_2.tscn",
	LINK_1: "res://scenes/common/player_characters/lockon/target_markers/link_1.tscn",
	LINK_2: "res://scenes/common/player_characters/lockon/target_markers/link_2.tscn",
	LINK_3: "res://scenes/common/player_characters/lockon/target_markers/link_3.tscn",
}
var meta_ids := {
	PS_CROSS: 0, PS_CIRCLE: 1, PS_SQUARE: 2, PS_TRIANGLE: 3,
	DEFAM: 4, DIVEBOMB: 5, DOOM: 6, LC_1: 7, LC_2: 8, LC_3: 9, 
	LR_ORB: 10, SPREAD_MARKER: 11, GAZE: 12, STACK_MARKER: 13, CD_COG: 14,
	SPREAD_MARKER_APOC: 15, 
	ATTACK_1: 16, ATTACK_2: 17, ATTACK_3: 18, ATTACK_4: 19,
	STOP_1: 20, STOP_2: 21, LINK_1: 22, LINK_2: 23, LINK_3: 24,
}

var lockon_node_path := "Lockon"
var loaded_scenes: Dictionary


func pre_load(lockon_id_list: Array) -> void:
	for lockon_id: int in lockon_id_list:
		ResourceLoader.load_threaded_request(res_paths[lockon_id])


# If null instance, make sure you pre_loaded the lockon.
func add_marker(lockon_id: int, target: Node3D) -> Node3D:
	assert(target.get_node(lockon_node_path), "Error. Missing lockon node (invalid path?).")
	if !loaded_scenes.has(lockon_id):
		loaded_scenes[lockon_id] = ResourceLoader.load_threaded_get(res_paths[lockon_id])
	var new_marker: Node3D = loaded_scenes[lockon_id].instantiate()
	if !new_marker.has_meta("id"):
		new_marker.set_meta("id", meta_ids[lockon_id])
	target.get_node(lockon_node_path).add_child(new_marker)
	return new_marker


# Returns true if successful.
func remove_marker(lockon_id: int, target: Node3D) -> bool:
	assert(target.get_node(lockon_node_path), "Error. Missing lockon node (invalid path?).")
	var lockon_nodes := target.get_node(lockon_node_path).get_children()
	for node in lockon_nodes:
		assert(node.has_meta("id"), "Error. Missing lockon node meta data (id).")
		if node.get_meta("id") == meta_ids[lockon_id]:
			node.queue_free()
			return true
	return false
