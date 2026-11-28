extends Area2D

@export var damage: float = 20.0

func _ready() -> void:
    body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
    var health_component := body.get_node_or_null("HealthComponent") as HealthComponent
    if health_component != null:
        health_component.take_damage(damage)
    elif body.has_method("take_damage"):
        body.take_damage(damage)
