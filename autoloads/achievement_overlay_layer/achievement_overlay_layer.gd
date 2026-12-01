class_name _AchievementOverlayLayer
extends CanvasLayer

# TODO: This hack won't be necessary once AchievementOverlay is given a class_name.
const AchievementOverlayType := preload("res://addons/sv_achievements/ui/achievement_overlay/achievement_overlay.gd")

@export_group("Internal Nodes")
@export var achievement_overlay: Node
@export var show_popup_option_accessor: OptionAccessor
@export var popup_corner_option_accessor: OptionAccessor


func _ready() -> void:
	if OptionsLifecycle.has_started():
		_set_show_popup_untyped(show_popup_option_accessor.get_value())
		_set_popup_corner_untyped(popup_corner_option_accessor.get_value())


func _set_show_popup_untyped(value: Variant) -> void:
	if value is not bool:
		push_error("Cannot set show popup as it was not a bool.")
		return
	
	achievement_overlay.visible = value


func _set_popup_corner_untyped(value: Variant) -> void:
	# TODO: Can't currently check by enum type because achievement_overlay doesn't have a strong type.
	if value is float:
		value = roundi(value)
	
	if value is not AchievementOverlayType.SceneCorner:
		push_error("Cannot set popup corner as it is wrong type.")
		return
	
	achievement_overlay.popup_corner = value 


# Signal connection
func _on_show_popup_option_accessor_option_modified(new_value: Variant) -> void:
	_set_show_popup_untyped(new_value)


# Signal connection
func _on_popup_corner_option_accessor_option_modified(new_value: Variant) -> void:
	_set_popup_corner_untyped(new_value)
