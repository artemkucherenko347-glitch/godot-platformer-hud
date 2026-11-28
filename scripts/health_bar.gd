extends TextureProgressBar

@export var health_component: Node

func _ready() -> void:
    if health_component == null:
        health_component = get_tree().current_scene.get_node_or_null("Player/HealthComponent")
    if health_component == null:
        push_warning("HealthBar requires a HealthComponent reference.")
        return
    max_value = health_component.max_health
    value = health_component.current_health
    health_component.health_changed.connect(_on_health_changed)

func _on_health_changed(current, maximum) -> void:
    max_value = maximum
    create_tween().tween_property(self, "value", float(current), 0.2)
