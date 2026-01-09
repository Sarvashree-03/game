extends Control

@onready var energy_bar: ProgressBar = $EnergyBar
@onready var money_label: Label = $MoneyLabel

var displayed_energy: float = 0.0

func _ready():
	energy_bar.min_value = 0
	energy_bar.max_value = PlayerStats.max_energy
	displayed_energy = PlayerStats.energy
	energy_bar.value = displayed_energy

func _process(delta):
	# --------------------
	# Smooth bar animation
	# --------------------
	displayed_energy = lerp(displayed_energy, PlayerStats.energy, 8.0 * delta)
	energy_bar.value = displayed_energy

	# --------------------
	# Change color when low
	# --------------------
	if PlayerStats.energy <= 20:
		energy_bar.modulate = Color(1, 0.3, 0.3) # red
	else:
		energy_bar.modulate = Color(1, 1, 1) # normal

	# --------------------
	# Update money text
	# --------------------
	money_label.text = "₹" + str(PlayerStats.money)
