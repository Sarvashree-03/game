extends Area2D

@onready var dialog: ConfirmationDialog = $PayDialog

const STAY_COST := 500

func _ready():
	dialog.hide()
	dialog.confirmed.connect(_on_confirmed)
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body.name == "player":
		dialog.popup_centered()

func _on_confirmed():
	if PlayerStats.spend_money(STAY_COST):
		PlayerStats.restore_energy(50)
		print("₹500 paid. Energy restored.")
	else:
		print("Not enough money!")
