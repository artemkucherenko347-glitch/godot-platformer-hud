extends Area2D

@onready var collision_shape: CollisionShape2D = $CollisionShape2D
var collected := false

func _ready() -> void:
    body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
    if collected or not body is Player:
        return
    var wallet := body.get_node_or_null("CoinWallet") as CoinWallet
    if wallet == null:
        return
    collected = true
    wallet.add_coins()
    collision_shape.set_deferred("disabled", true)
    queue_free()
