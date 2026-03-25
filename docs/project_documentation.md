# Pong 游戏项目文档

## 项目概述

这是一个基于 Godot 4.6 引擎的 Pong 游戏项目，实现了经典的 Pong 游戏功能，包括玩家控制、AI 控制、碰撞检测、得分系统和游戏状态管理。

## 项目结构

```
d:\godot-learn\
├── .godot/               # Godot编辑器生成的缓存和配置文件
├── background/           # 背景场景
│   └── node.tscn         # 背景场景文件
├── docs/                 # 文档目录
│   ├── improvements.md   # 改进建议
│   └── project_documentation.md  # 项目文档
├── picture/              # 图片资源
│   ├── moon.png          # 月亮图片
│   └── moon.png.import   # 图片导入配置
├── test/                 # 测试目录
│   └── test_game.gd      # 游戏测试文件
├── area_2d.tscn          # 主场景文件
├── ball.gd               # 球的脚本文件
├── paddle.gd             # 挡板的脚本文件
├── game_manager.gd       # 游戏管理器脚本
├── icon.svg              # 项目图标
└── project.godot         # 项目配置文件
```

## 技术配置

- **Godot版本**: 4.6
- **渲染器**: Forward Plus
- **物理引擎**: Jolt Physics
- **渲染设备驱动**: DirectX 12 (Windows)
- **主场景**: area_2d.tscn

## 核心组件

### 1. 场景结构 (area_2d.tscn)

主场景包含以下节点：

- **Game** (Node2D): 游戏管理器，负责游戏状态管理
- **PlayerPaddle** (CharacterBody2D): 玩家控制的挡板
  - **ColorRect**: 挡板的视觉表示
  - **CollisionShape2D**: 挡板的碰撞形状
  - **Area2D**: 用于碰撞检测
- **AI_Paddle** (CharacterBody2D): AI控制的挡板
  - **ColorRect**: 挡板的视觉表示
  - **CollisionShape2D**: 挡板的碰撞形状
  - **Area2D**: 用于碰撞检测
- **Ball** (Area2D): 游戏球
  - **CollisionShape2D**: 球的碰撞形状
  - **Sprite2D**: 球的视觉表示（使用月亮图片）
- **PlayerScore** (Label): 玩家得分显示
- **AIScore** (Label): AI得分显示
- **StartScreen**: 游戏开始屏幕
- **PauseScreen**: 游戏暂停屏幕
- **GameOverScreen**: 游戏结束屏幕

### 2. 脚本文件

#### ball.gd

- **功能**: 实现球的移动、碰撞检测和得分逻辑
- **主要方法**:
  - `_ready()`: 初始化球的速度和方向
  - `_process(delta)`: 更新球的位置，处理边界检测
  - `reset()`: 重置球的位置和方向
  - `_on_area_entered(area)`: 处理球与挡板的碰撞

#### paddle.gd

- **功能**: 实现挡板的移动，包括玩家控制和AI控制
- **主要方法**:
  - `_ready()`: 初始化挡板属性
  - `_process(delta)`: 根据游戏状态更新挡板位置
  - `player_movement(delta)`: 处理玩家控制
  - `aI_movement(delta)`: 处理AI控制

#### game_manager.gd

- **功能**: 管理游戏状态、得分和UI界面
- **主要方法**:
  - `_ready()`: 初始化游戏状态和UI引用
  - `start_game()`: 开始游戏
  - `pause_game()`: 暂停游戏
  - `resume_game()`: 恢复游戏
  - `add_score(side)`: 增加得分
  - `game_over(winner)`: 处理游戏结束
  - `reset_game()`: 重置游戏状态

## 游戏功能

### 1. 游戏流程

1. **游戏开始**: 玩家点击开始屏幕的 "Start Game" 按钮
2. **游戏进行**: 玩家控制左侧挡板，AI控制右侧挡板，球在两者之间反弹
3. **得分**: 球进入对方区域得分
4. **游戏结束**: 先达到10分的一方获胜
5. **游戏重置**: 游戏结束后可以重新开始

### 2. 控制方式

- **玩家控制**: 使用上下方向键或 W/S 键控制左侧挡板
- **AI控制**: AI自动追踪球的位置
- **暂停游戏**: 按 Esc 键暂停游戏

### 3. 碰撞检测

- **球与挡板碰撞**: 球会根据碰撞位置反弹，产生不同的角度
- **球与边界碰撞**: 球碰到上下边界会反弹
- **球与左右边界碰撞**: 球碰到左右边界会得分并重置

### 4. 得分系统

- **玩家得分**: 球进入AI区域，玩家得1分
- **AI得分**: 球进入玩家区域，AI得1分
- **获胜条件**: 先达到10分的一方获胜

## 技术实现

### 1. 碰撞检测

- 使用 Area2D 节点实现碰撞检测
- 球与挡板碰撞时，根据碰撞位置计算反弹角度
- 球与边界碰撞时，简单地反转垂直速度

### 2. AI 控制

- 实现了简单的AI追踪逻辑
- AI会根据球的位置调整挡板位置
- 添加了随机性，使AI不是完美的

### 3. UI 系统

- 使用 ColorRect 和 VBoxContainer 实现游戏界面
- 实现了开始、暂停和结束屏幕
- 使用 Label 显示得分

### 4. 游戏状态管理

- 使用游戏管理器脚本管理游戏状态
- 实现了游戏开始、暂停、恢复和结束的逻辑
- 处理得分和游戏结束条件

## 测试

- 使用 Gut 测试框架编写了单元测试
- 测试了球的初始化、重置、得分增加和游戏结束逻辑

## 改进建议

详细的改进建议请参考 `docs/improvements.md` 文件。

## 运行说明

1. 启动 Godot 引擎
2. 在项目管理器中，点击"导入"按钮
3. 浏览到 `d:\godot-learn` 目录，选择 `project.godot` 文件
4. 点击"导入并编辑"按钮
5. 在 Godot 编辑器中，点击顶部工具栏的"运行"按钮（播放图标）或使用快捷键 `F5` 来运行游戏

## 总结

本项目成功实现了一个完整的 Pong 游戏，包括玩家控制、AI 控制、碰撞检测、得分系统和游戏状态管理。通过模块化设计和面向对象编程，代码结构清晰，易于维护。同时，通过编写单元测试，确保了游戏核心功能的正确性。

该项目展示了 Godot 引擎的基本功能，包括节点系统、脚本系统、信号系统、物理碰撞和 UI 系统，是一个很好的 Godot 学习示例。