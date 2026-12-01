class_name _AchievementPopupCornerOptionOptionButton
extends OptionOptionButton

# TODO: This hack won't be necessary once AchievementOverlay is given a class_name.
const AchievementOverlayType := preload("res://addons/sv_achievements/ui/achievement_overlay/achievement_overlay.gd")


# Override
func _pre_populate() -> void:
	add_item("Top Left", AchievementOverlayType.SceneCorner.TOP_LEFT)
	add_item("Top Right", AchievementOverlayType.SceneCorner.TOP_RIGHT)
	add_item("Bottom Left", AchievementOverlayType.SceneCorner.BOTTOM_LEFT)
	add_item("Bottom Right", AchievementOverlayType.SceneCorner.BOTTOM_RIGHT)
