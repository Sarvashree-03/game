extends Area2D

const STAY_COST := 500
var player_inside := false


@onready var dialog := get_node_or_null("PayDialog")

func _ready():
	if dialog == null:
		push_error("PayDialog not found! Check node path.")
		return

	dialog.hide()
	dialog.confirmed.connect(_on_confirmed)
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body.name == "player" and not player_inside:
		player_inside = true
		dialog.popup_centered()




func _on_confirmed():
	if PlayerStats.spend_money(STAY_COST):
		PlayerStats.energy = PlayerStats.max_energy
		dialog.hide()
		print("₹500 paid. Room booked. Energy restored.")
	else:
			print("Not enough money!")

		


func _on_body_exited(body: Node2D) -> void:
	if body.name == "player":
		player_inside = false
