extends CharacterBody2D

# --------------------
# MOVEMENT SETTINGS
# --------------------
const SPEED := 300.0
const JUMP_VELOCITY := -400.0

# --------------------
# ENERGY SETTINGS
# --------------------
const ENERGY_DRAIN_PER_SECOND := 10.0

func _physics_process(delta: float) -> void:
	# --------------------
	# GRAVITY
	# --------------------
	if not is_on_floor():
		velocity.y += get_gravity().y * delta

	# --------------------
	# JUMP
	# --------------------
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# --------------------
	# HORIZONTAL MOVEMENT
	# --------------------
	var direction := Input.get_axis("ui_left", "ui_right")

	if direction != 0:
		velocity.x = direction * SPEED

		# 🔥 Drain energy ONLY while moving
		PlayerStats.consume_energy(ENERGY_DRAIN_PER_SECOND * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
