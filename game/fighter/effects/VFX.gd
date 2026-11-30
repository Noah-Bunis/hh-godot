extends Node2D

@onready var timer := $NetworkTimer
@onready var anim := $NetworkAnimationPlayer

func _network_spawn(data: Dictionary) -> void:
	if (Global.effects_animations_enabled):
		visible = true
	else:
		visible = false
	var spawn_global_position : Vector2 = Vector2()
	spawn_global_position.x = SGFixed.to_float(data['position_x'])
	spawn_global_position.y = SGFixed.to_float(data['position_y'])
	if (data['leftface']):
		self.scale.x = -1 * Util.fixed_abs(self.scale.x)
	self.global_position = spawn_global_position
	anim.seek(0.0, true)
	anim.play("Hit")
	timer.start()

func _network_despawn() -> void:
	visible = false
	self.scale.x = Util.fixed_abs(self.scale.x)
	timer.stop()
	anim.stop(true)

func _on_NetworkTimer_timeout():
	SyncManager.despawn(self)
