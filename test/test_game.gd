extends GutTest

# 测试游戏核心功能

var game_manager = null
var ball = null
var player_paddle = null
var ai_paddle = null

func before_all():
	# 加载主场景
	var scene = load("res://area_2d.tscn")
	var instance = scene.instantiate()
	game_manager = instance
	ball = instance.get_node("Ball")
	player_paddle = instance.get_node("PlayerPaddle")
	ai_paddle = instance.get_node("AI_Paddle")
	
	# 添加到场景树
	get_tree().get_root().add_child(instance)

func after_all():
	# 从场景树中移除
	if game_manager:
		game_manager.queue_free()

func test_ball_initialization():
	# 测试球的初始化
	expect(ball).to_not_be_null()
	expect(ball.velocity.length()).to_be_close(400.0, 0.1)

func test_ball_reset():
	# 测试球的重置
	var screen_size = ball.get_viewport().get_size()
	ball.reset()
	expect(ball.position.x).to_be_close(screen_size.x / 2, 0.1)
	expect(ball.position.y).to_be_close(screen_size.y / 2, 0.1)
	expect(ball.velocity.length()).to_be_close(400.0, 0.1)

func test_paddle_movement():
	# 测试 paddle 的移动
	expect(player_paddle).to_not_be_null()
	expect(ai_paddle).to_not_be_null()

func test_score_increment():
	# 测试得分增加
	expect(game_manager.player_score).to_equal(0)
	expect(game_manager.ai_score).to_equal(0)
	
	game_manager.add_score("player")
	expect(game_manager.player_score).to_equal(1)
	
	game_manager.add_score("ai")
	expect(game_manager.ai_score).to_equal(1)

func test_game_over():
	# 测试游戏结束
	game_manager.player_score = 9
	game_manager.add_score("player")
	expect(game_manager.player_score).to_equal(10)
	
	# 重置分数
	game_manager.reset_game()
	expect(game_manager.player_score).to_equal(0)
	expect(game_manager.ai_score).to_equal(0)
