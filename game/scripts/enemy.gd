extends CharacterBody2D

var health = 20
var speed =  60
var direction = 1
var dam = 50
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var player = get_tree().get_first_node_in_group("player")
@onready var enehitbox: Node2D = $enehitbox
@onready var collision_shape_2d: CollisionShape2D = $enehitbox/CollisionShape2D

var is_attacking = false

func _process(delta: float) -> void:
	if player:
		var player_x = player.global_position.x
		follow_player(player_x , delta)
		
	 
		

func follow_player(px,d):
	if abs(px - position.x) < 500:
		if (px - 45) > position.x :
			if direction == -1:
				direction = 1
				animated_sprite_2d.flip_h = false
			position.x += speed * d * direction
		elif (px + 45) < position.x:
			direction = -1
			animated_sprite_2d.flip_h = true
			position.x += speed *  d * direction 
		else :
			attack()
			is_attacking = true
		
		
		
			
func attack():
		animated_sprite_2d.play("attack1")
		collision_shape_2d.disabled= false
		await get_tree().create_timer(0.6).timeout
		collision_shape_2d.disabled = true
		is_attacking=false

func _on_enehitbox_body_entered(body: Node2D) -> void:
	
	if body.is_in_group("player"):

		body.dmg1(dam)
		
func dmg(damage):
	health-=damage
	if health <= 0 :
		animated_sprite_2d.play("death")
		await get_tree().create_timer(1).timeout
		queue_free()
	animated_sprite_2d.play("hurt")
	
	
