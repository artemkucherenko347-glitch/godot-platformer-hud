class_name HealthComponent
extends Node

signal health_changed(current, maximum)
signal died

@export var max_health: float = 100.0
@export var invincibility_duration: float = 1.0

var current_health: float = 100.0
var is_invulnerable := false

func _ready() -> void:
    current_health = max_health
    health_changed.emit(current_health, max_health)

func take_damage(amount: float) -> void:
    if is_invulnerable or current_health <= 0.0:
        return
    current_health = maxf(current_health - amount, 0.0)
    health_changed.emit(current_health, max_health)
    if current_health <= 0.0:
        died.emit()
        return
    is_invulnerable = true
    get_tree().create_timer(invincibility_duration).timeout.connect(_end_invulnerability)

func _end_invulnerability() -> void:
    is_invulnerable = false
