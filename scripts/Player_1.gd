extends CharacterBody2D

@export var is_player2 : bool = false
@export var max_run_speed := 420.0
@export var move_speed := 2400.0
@export var jump_velocity := 600.0
@export var friction := 1.15
@export var air_friction := 1.02
@export var dash_duration := 0.18
@export var gravity := 1000.0
@export var base_knockback := 50.0
@export var base_knockback_up := 15.0
@export var dash_speed := 850.0
@export var boost := 500.0
@export var max_jumps := 2

@onready var cooldown_timer := $"attack_cooldown"
@onready var anim_timer := $"anim_reset"
@onready var hit_stun := $"hit_stun"
@onready var sprite1 : AnimatedSprite2D = $Node2D/P1
@onready var sprite2 : AnimatedSprite2D = $Node2D/P2

var sprite : AnimatedSprite2D
var damage := 0
var direction := 1
var target_player : CharacterBody2D

var jumps_remaining := 2
var _prev_jump_key_pressed := false
var _has_hit_this_dash := false

var can_move := true
var can_attack := true
var is_dashing := false
var dash_timer := 0.0


func _ready() -> void:
	if not is_in_group("players"):
		add_to_group("players")

	if is_player2:
		Global.player2 = self
		direction = -1
		sprite1.hide()
		sprite2.show()
		sprite = sprite2
	else:
		Global.player1 = self
		direction = 1
		sprite2.hide()
		sprite1.show()
		sprite = sprite1

	if sprite:
		sprite.flip_h = (direction < 0)

	# Connect timers for both Player 1 and Player 2
	if cooldown_timer and not cooldown_timer.timeout.is_connected(_on_attack_cooldown_timeout):
		cooldown_timer.timeout.connect(_on_attack_cooldown_timeout)
	if anim_timer and not anim_timer.timeout.is_connected(_on_anim_reset_timeout):
		anim_timer.timeout.connect(_on_anim_reset_timeout)
	if hit_stun and not hit_stun.timeout.is_connected(_on_hit_stun_timeout):
		hit_stun.timeout.connect(_on_hit_stun_timeout)

	jumps_remaining = max_jumps


func _physics_process(delta: float) -> void:
	
	if Global.pause_game:
		velocity = Vector2.ZERO
		move_and_slide()
		return
		
	
	
	if is_dashing:
		dash_timer -= delta
		velocity.x = dash_speed * direction
		_check_dash_hit()
		if dash_timer <= 0.0:
			is_dashing = false
			can_move = true
	else:
		var axis := _get_move_axis()
		if can_move:
			velocity.x += axis * move_speed * delta
			velocity.x = clampf(velocity.x, -max_run_speed, max_run_speed)
			if absf(axis) < 0.05:
				velocity.x /= friction
			face_movement_direction(axis)
			try_jump()

		try_dash_attack()

	if not is_on_floor():
		velocity.y += gravity * delta
	else:
		velocity.y /= air_friction
		jumps_remaining = max_jumps

	move_and_slide()
	update_animation()


func _get_move_axis() -> float:
	if is_player2:
		var left := 1.0 if Input.is_key_pressed(KEY_LEFT) else 0.0
		var right := 1.0 if Input.is_key_pressed(KEY_RIGHT) else 0.0
		return right - left
	else:
		var left := 1.0 if Input.is_key_pressed(KEY_A) else 0.0
		var right := 1.0 if Input.is_key_pressed(KEY_D) else 0.0
		return right - left


func _wants_jump() -> bool:
	var key_down := Input.is_key_pressed(KEY_UP) if is_player2 else Input.is_key_pressed(KEY_W)
	var pressed_now := key_down and not _prev_jump_key_pressed
	_prev_jump_key_pressed = key_down
	return pressed_now


func try_jump() -> void:
	if can_move and jumps_remaining > 0 and _wants_jump():
		velocity.y = -jump_velocity
		jumps_remaining -= 1


func _wants_dash_attack() -> bool:
	if is_player2:
		return Input.is_key_pressed(KEY_DOWN)
	return Input.is_key_pressed(KEY_S)


func face_movement_direction(axis: float) -> void:
	if sprite == null:
		return

	if absf(axis) > 0.05:
		direction = -1 if axis < 0.0 else 1
	elif absf(velocity.x) > 40.0:
		direction = -1 if velocity.x < 0.0 else 1

	sprite.flip_h = (direction < 0)


func try_dash_attack() -> void:
	if _wants_dash_attack() and can_attack and can_move:
		can_attack = false
		can_move = false
		is_dashing = true
		_has_hit_this_dash = false
		dash_timer = dash_duration
		velocity.x = dash_speed * direction
		if sprite.sprite_frames and sprite.sprite_frames.has_animation("attack"):
			sprite.play("attack")
		if cooldown_timer:
			cooldown_timer.start()


func _check_dash_hit() -> void:
	if _has_hit_this_dash:
		return
	if is_instance_valid(target_player) and target_player.has_method("get_attacked"):
		_has_hit_this_dash = true
		target_player.get_attacked(self)


func update_animation() -> void:
	if sprite == null or sprite.sprite_frames == null:
		return
	if sprite.animation in ["attack", "hit"] and sprite.is_playing():
		return

	if absf(velocity.x) > 30.0 and sprite.sprite_frames.has_animation("movement"):
		if sprite.animation != "movement" or not sprite.is_playing():
			sprite.play("movement")
	elif sprite.sprite_frames.has_animation("idle"):
		if sprite.animation != "idle" or not sprite.is_playing():
			sprite.play("idle")


func get_attacked(body) -> void:
	damage += 5
	Global.health_change.emit(is_player2, damage)

	var knock_dir := direction
	if body != null and "direction" in body:
		knock_dir = body.direction

	is_dashing = false
	velocity = Vector2(base_knockback * damage * knock_dir, -base_knockback_up * damage)

	if sprite.sprite_frames and sprite.sprite_frames.has_animation("hit"):
		sprite.play("hit")
	if anim_timer:
		anim_timer.start()
	if hit_stun:
		hit_stun.start()

	can_move = false
	can_attack = false


func reset_damage() -> void:
	damage = 0
	velocity = Vector2.ZERO
	is_dashing = false
	can_move = true
	can_attack = true
	jumps_remaining = max_jumps
	Global.health_change.emit(is_player2, damage)
	



func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("players") and body != self:
		target_player = body


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body == target_player:
		target_player = null


func _on_anim_reset_timeout() -> void:
	can_move = true


func _on_hit_stun_timeout() -> void:
	can_move = true
	can_attack = true


func _on_attack_cooldown_timeout() -> void:
	can_attack = true
