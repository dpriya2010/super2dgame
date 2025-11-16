extends CanvasLayer


var ammo = 0
var current_weapon = "Fist"

func _ready():
	$Weapons.animation_finished.connect(_on_AnimatedSprite2D_animation_finished)

func _process(delta):
	if Input.is_action_just_pressed("ui_select"):
		if current_weapon == "Fist":
			$Weapons.play("Fist_Punching")
			
		elif current_weapon == "Gun":
			if ammo > 0:
				$Weapons.play("Gun_Shoot")
				ammo -= 1
				
func _on_AnimatedSprite2D_animation_finished():
	if  current_weapon == "Fist":
		$Weapons.play("Fist_Idle")
		
	elif  current_weapon == "Gun":
		$Weapons.play("Gun_Idle")
