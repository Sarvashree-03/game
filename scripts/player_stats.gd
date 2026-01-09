extends Node

# --------------------
# PLAYER STATS
# --------------------
var max_energy: float = 100.0
var energy: float = 100.0
var money: int = 1000

# --------------------
# MONEY
# --------------------
func spend_money(amount: int) -> bool:
	if money >= amount:
		money -= amount
		return true
	return false

func add_money(amount: int):
	money += amount

# --------------------
# ENERGY
# --------------------
func consume_energy(amount: float):
	energy = max(energy - amount, 0)

func restore_energy(amount: float):
	energy = min(energy + amount, max_energy)
