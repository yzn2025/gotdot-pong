extends Area2D

var speed = 400.0
var velocity = Vector2()
var game_manager = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# 获取游戏管理器的引用
	game_manager = get_parent()
	# 连接碰撞信号
	area_entered.connect(_on_area_entered)
	# 初始化球的速度和方向
	reset()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# 只有在游戏激活时才更新球的位置
	if game_manager and game_manager.is_game_active:
		# 更新球的位置
		position += velocity * delta
		
		# 边界检测（上下边界）
		var screen_size = get_viewport().get_size()
		if position.y < 0 or position.y > screen_size.y:
			velocity.y = -velocity.y
			# 确保球不会超出边界
			position.y = clamp(position.y, 0, screen_size.y)
		
		# 边界检测（左右边界，得分）
		if position.x < 0:
			# AI得分
			if game_manager:
				game_manager.add_score("ai")
			reset()
		elif position.x > screen_size.x:
			# 玩家得分
			if game_manager:
				game_manager.add_score("player")
			reset()

func reset():
	# 重置球的位置到中心
	var screen_size = get_viewport().get_size()
	position = Vector2(screen_size.x / 2, screen_size.y / 2)
	
	# 随机方向
	var angle = randf_range(-PI/4, PI/4)
	if randf() > 0.5:
		angle += PI
	velocity = Vector2(cos(angle), sin(angle)) * speed

func _on_area_entered(area: Area2D) -> void:
	# 碰撞检测
	if area.is_in_group("paddle"):
		# 反弹逻辑
		var paddle = area.get_parent()
		var hit_position = position.y - paddle.position.y
		var normalized_hit = hit_position / (paddle.get_node("CollisionShape2D").shape.size.y / 2)
		var bounce_angle = normalized_hit * PI/4
		
		# 根据碰撞的 paddle 调整水平方向
		if paddle.name == "PlayerPaddle":
			velocity = Vector2(1, sin(bounce_angle)) * speed
		else:
			velocity = Vector2(-1, sin(bounce_angle)) * speed
