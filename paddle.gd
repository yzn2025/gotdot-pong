extends CharacterBody2D

var speed = 500.0
var is_ai = false
var ball = null



func _ready() -> void:
	# 检查是否是AI paddle
	if name == "AI_Paddle":
		is_ai = true
	# 获取球的引用
	ball = get_parent().get_node("Ball")

func _process(delta: float) -> void:
	# 只有在游戏激活时才移动 paddle
	var game_manager = get_parent()
	if game_manager and game_manager.is_game_active:
		if is_ai:
			aI_movement(delta)
		else:
			player_movement(delta)

func player_movement(delta: float) -> void:
	# 玩家控制
	var input_dir = Input.get_axis("ui_up", "ui_down")
	# 也支持 W/S 键
	if Input.is_key_pressed(87):  # KEY_W
		input_dir = -1.0
	elif Input.is_key_pressed(83):  # KEY_S
		input_dir = 1.0
	
	velocity.y = input_dir * speed
	move_and_slide()
	
	# 边界检测
	var screen_size = get_viewport().get_size()
	position.y = clamp(position.y, 50, screen_size.y - 50)

func aI_movement(delta: float) -> void:
	if ball:
		# 简单的AI逻辑，跟踪球的位置
		var target_y = ball.position.y
		var direction = 1.0 if target_y > position.y else -1.0
		
		# 添加一些随机性，让AI不是完美的
		var error_margin = randf_range(10, 50)
		if abs(target_y - position.y) > error_margin:
			velocity.y = direction * speed * 0.8  # AI稍微慢一点
		else:
			velocity.y = 0
		
		move_and_slide()
		
		# 边界检测
		var screen_size = get_viewport().get_size()
		position.y = clamp(position.y, 50, screen_size.y - 50)
