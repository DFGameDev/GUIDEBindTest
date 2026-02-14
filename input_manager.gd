extends Node

class_name InputManager

# Is process_mode: Always
@export var gameplay_layer:GUIDEMappingContext
@export var ui_layer:GUIDEMappingContext

@export var switch_to_ui:GUIDEAction # Bound to ESC on 'ui_layer'
@export var switch_to_gameplay:GUIDEAction # Bound to ESC on 'gameplay_layer'


func _ready() -> void:
	GUIDE.enable_mapping_context(gameplay_layer)
	switch_to_gameplay.just_triggered.connect(on_switch_to_gameplay)
	switch_to_ui.just_triggered.connect(on_switch_to_ui)

func on_switch_to_gameplay() -> void:
	GUIDE.enable_mapping_context(gameplay_layer, true)

func on_switch_to_ui() -> void:
	GUIDE.enable_mapping_context(ui_layer, true)
