extends CharacterBody2D

var speed = 350
var direction = Vector2(1,0.5).normalized()

func _physics_process(delta):

    velocity = direction * speed
    var collision = move_and_collide(velocity * delta)

    if collision:
        direction = direction.bounce(collision.get_normal())
