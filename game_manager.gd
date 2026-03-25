extends Node2D

var player_score = 0
var ai_score = 0
var player_score_label = null
var ai_score_label = null
var ball = null
var is_game_active = false
var start_screen = null
var pause_screen = null
var game_over_screen = null
var winner_label = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# 获取引用
	player_score_label = get_node("PlayerScore")
	ai_score_label = get_node("AIScore")
	ball = get_node("Ball")
	start_screen = get_node("StartScreen")
	pause_screen = get_node("PauseScreen")
	game_over_screen = get_node("GameOverScreen")
	winner_label = get_node("GameOverScreen/VBoxContainer/WinnerLabel")
	
	# 连接按钮信号
	get_node("StartScreen/VBoxContainer/StartButton").pressed.connect(start_game)
	get_node("PauseScreen/VBoxContainer/ResumeButton").pressed.connect(resume_game)
	get_node("GameOverScreen/VBoxContainer/RestartButton").pressed.connect(restart_game)
	
	# 初始化得分显示
	update_score_display()
	
	# 暂停游戏
	set_process(false)

func _process(delta: float) -> void:
	# 检测暂停输入
	if Input.is_action_just_pressed("ui_cancel") and is_game_active:
		pause_game()

func start_game() -> void:
	# 开始游戏
	start_screen.visible = false
	is_game_active = true
	set_process(true)
	ball.reset()

func pause_game() -> void:
	# 暂停游戏
	pause_screen.visible = true
	is_game_active = false
	set_process(false)

func resume_game() -> void:
	# 恢复游戏
	pause_screen.visible = false
	is_game_active = true
	set_process(true)

func restart_game() -> void:
	# 重启游戏
	game_over_screen.visible = false
	reset_game()
	start_screen.visible = true
	set_process(false)

func add_score(side: String) -> void:
	# 增加得分
	if side == "player":
		player_score += 1
	elif side == "ai":
		ai_score += 1
	
	# 更新得分显示
	update_score_display()
	
	# 检查游戏是否结束
	check_game_over()

func update_score_display() -> void:
	# 更新得分标签
	if player_score_label:
		player_score_label.text = str(player_score)
	if ai_score_label:
		ai_score_label.text = str(ai_score)

func check_game_over() -> void:
	# 检查是否达到获胜分数（例如10分）
	if player_score >= 10:
		game_over("player")
	elif ai_score >= 10:
		game_over("ai")

func game_over(winner: String) -> void:
	# 游戏结束逻辑
	print("Game Over! Winner: " + winner)
	
	# 显示游戏结束屏幕
	game_over_screen.visible = true
	winner_label.text = "Winner: " + winner.capitalize()
	is_game_active = false
	set_process(false)

func reset_game() -> void:
	# 重置游戏状态
	player_score = 0
	ai_score = 0
	update_score_display()
	
	# 重置球的位置
	if ball:
		ball.reset()

func set_timer(duration: float, callback: Callable) -> void:
	# 创建一个临时的Timer节点来处理延迟
	var timer = Timer.new()
	timer.wait_time = duration
	timer.one_shot = true
	timer.timeout.connect(callback)
	add_child(timer)
	timer.start()
	timer.timeout.connect(timer.queue_free)
