extends CharacterBody2D

var health = 20
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

func dmg(damage):
	print("true")
	health-=damage
	if health <= 0 :
		animated_sprite_2d.play("death")
		await get_tree().create_timer(1).timeout
		queue_free()
	animated_sprite_2d.play("hurt")
	
	
