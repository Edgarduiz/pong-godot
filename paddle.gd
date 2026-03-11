extends CharacterBody2D

const SPEED = 400

func _physics_process(delta):
    var direction = 0

    if name == "Player":
        if Input.is_action_pressed("ui_up"):
            direction -= 1
        if Input.is_action_pressed("ui_down"):
            direction += 1

    velocity.y = direction * SPEED
    move_and_slide()
