extends CanvasLayer

# Is process_mode: Always
@export var ui_context:GUIDEMappingContext

@export var accept:GUIDEAction # Bound to SPACE key on 'ui_layer'
@export var switch_to_gameplay:GUIDEAction # Bound to ESC key on 'gameplay_layer'

@onready var _resume_button:Button = %ResumeButton
@onready var _input_manager:InputManager = %InputManager


func _ready() -> void:
	GUIDE.input_mappings_changed.connect(on_context_change)
	accept.just_triggered.connect(on_accept_just_triggered)
	_resume_button.pressed.connect(on_resume_button_pressed)

func on_context_change() -> void:
	if GUIDE.is_mapping_context_enabled(ui_context):
		toggle_ui(true)
	else:
		toggle_ui(false)

func toggle_ui(enable:bool) -> void:
	visible = enable
	get_tree().paused = enable
	if enable:
		_resume_button.grab_focus()
	else:
		_resume_button.release_focus()

func on_accept_just_triggered() -> void:
	var focus = get_tree().get_root().gui_get_focus_owner()
	if focus is Button:
		focus.emit_signal("pressed")

func on_resume_button_pressed() -> void:
	toggle_ui(false)
	_input_manager.on_switch_to_gameplay()
	
