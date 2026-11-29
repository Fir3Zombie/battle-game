extends CharacterBody2D


const SPEED := 300.0
const JUMP_VELOCITY := -400.0
const double_tap_time  := 0.3
const DASH_SPEED := 1100.0
const DASH_DURATION := 0.09
const DASH_COOLDOWN := 0.6
const KNOCKBACK := 650.0

var double_jump := true
var direction := -1
var in_attack_area := false
var last_press_time := 0.0
var last_tap_direction := 0
var is_dashing := false
var knockback_time_left := 0.0

var dash_time_left := 0.0
var dash_cooldown_left := 0.0
var has_hit_this_dash := false

@onready var attack_timer := $attack_timer
@onready var attack_cooldown := $attack_cooldown


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if dash_time_left >0:
		dash_time_left -= delta
		if dash_time_left <= 0:
			is_dashing = false
			
	if dash_cooldown_left > 0:
		dash_cooldown_left -= delta
		
	
	if is_on_floor():
		double_jump = true
	# Handle jump.
	if Input.is_action_just_pressed("ui_up1") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		double_jump = true
		#this adds a double jump to the charecter
	if not is_on_floor() and Input.is_action_just_pressed("ui_up1") and double_jump == true:
			velocity.y = JUMP_VELOCITY
			double_jump = false
			
	# adding an attack
	#??????????????????????????????????????????????????????????????????????
	
	
	if Input.is_action_just_pressed("ui_right1"):
		if attack_timer.time_left > 0 and last_tap_direction == 1:
			attack_timer.stop()
			attack()
		else:
			attack_timer.start()
			last_tap_direction = 1
			
	elif Input.is_action_just_pressed("ui_left1"):
		if attack_timer.time_left > 0 and last_tap_direction == -1:
			attack_timer.stop()
			attack()
		else:
			attack_timer.start()
			last_tap_direction = -1
			
			
		
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_direction := Input.get_axis("ui_left1", "ui_right1")  
	
	if input_direction != 0 and not is_dashing and knockback_time_left <= 0:
		direction = int(sign(input_direction))
		
	if is_dashing:
		velocity.x = DASH_SPEED * direction
		
	elif knockback_time_left >0:
		knockback_time_left = max(knockback_time_left - delta, 0.0)
		
	else:
		if input_direction !=0:
			velocity.x = input_direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
			

	move_and_slide()
#this sets up the method for the player allowing me to do stuff with player 1 specifically more easily.
func player1():
	pass
	
	
func _on_attack_timer_timeout() -> void:
	pass # Replace with function body.
	
func _on_attack_cooldown_timeout() -> void:
	is_dashing = false




func attack():
	if dash_cooldown_left > 0:
		return
	
	is_dashing = true
	has_hit_this_dash = false
	
	dash_time_left = DASH_DURATION
	dash_cooldown_left = DASH_COOLDOWN
	
	velocity.x = DASH_SPEED * direction
	velocity.y = 0
	
	print("player-1 dash")
	
	
	

func _on_attack_area_body_entered(body: Node2D) -> void:
	if body.has_method("player2") and is_dashing and not has_hit_this_dash:
		has_hit_this_dash = true
		in_attack_area = true
		
		var knockback_direction = sign(body.global_position.x - global_position.x)
		
		if knockback_direction == 0:
			knockback_direction = direction
		
		body.velocity.x = KNOCKBACK * direction
		body.velocity.y = -300
		body.knockback_time_left = 0.25
			
	print("player 2 has been hit!")

func _on_attack_area_body_exited(body: Node2D) -> void:
	if body.has_method("player2"):
		in_attack_area = false
		print("player2 out of area")
