extends Node2D

@onready var ball = $Ball
@onready var enemy = $Enemy

func _process(delta):

    # IA básica
    if ball.position.y > enemy.position.y:
        enemy.position.y += 200 * delta
    elif ball.position.y < enemy.position.y:
        enemy.position.y -= 200 * delta
