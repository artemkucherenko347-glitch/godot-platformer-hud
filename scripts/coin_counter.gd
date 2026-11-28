extends Label

@export var wallet: Node

func _ready() -> void:
    if wallet == null:
        wallet = get_tree().current_scene.get_node_or_null("Player/CoinWallet")
    if wallet == null:
        push_warning("CoinLabel requires a CoinWallet reference.")
        return
    text = str(wallet.coins)
    wallet.coins_changed.connect(_on_coins_changed)

func _on_coins_changed(new_amount: int) -> void:
    text = str(new_amount)
