extends CharacterBody2D

var health = 100
const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var damage = 5 
@onready var animated_sprite = $AnimatedSprite2D
@onready var hitbox: Area2D = $hitbox
@onready var collision_shape_2d: CollisionShape2D = $hitbox/CollisionShape2D
var is_attacking = false

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		animated_sprite.play("jump")

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if velocity.x != 0:
		animated_sprite.flip_h = velocity.x < 0
		
	if is_attacking == false:
		if direction:
			velocity.x = direction * SPEED
			animated_sprite.play("run")
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
			animated_sprite.play("idle")
	
	if Input.is_action_pressed("atk"):
		attack()
		is_attacking=true
	move_and_slide()
	
	

func attack():
	is_attacking = true
	hitbox.scale.x = -1 if animated_sprite.flip_h else 1
	animated_sprite.play("attack")
	collision_shape_2d.set_deferred("disabled", false)
	await get_tree().create_timer(0.6).timeout
	collision_shape_2d.set_deferred("disabled", true)
	is_attacking = false

func _on_hitbox_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy"):
		body.dmg(damage)
		
func dmg1(dam):
	health-=dam
	if health <= 0 :
		animated_sprite.play("death")
		await get_tree().create_timer(1).timeout
		queue_free()
	animated_sprite.play("hurt")
		
		
		
