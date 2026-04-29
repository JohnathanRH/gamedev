extends MultiMeshInstance3D

## In meter
@export var SPEED : float = 8
@export var colAmount : int = 5
@export var colGap : int = 3
@export var rowGap : int = 5
@export var instanceCount : int = 250

var meshWidth = 2.696

func _ready() -> void:
	$hurtbox.hurt.connect(start_timer)
	$hurtbox.not_hurt.connect(stop_timer)
	
	var boxWidth = meshWidth * colAmount
	var boxStart = boxWidth/2
	
	$hurtbox/CollisionShape3D.shape.size.x = boxWidth
	$hurtbox.position.x = boxStart
	
	var col = 0
	var row = 0
	multimesh.instance_count = instanceCount
	for i in multimesh.instance_count:
		if (col / colGap == colAmount):
			row += rowGap
			col = 0
		multimesh.set_instance_transform(i, Transform3D(Basis(), Vector3(col, 0, row)))
		col += colGap

func _physics_process(delta: float) -> void:
	position.z += SPEED * delta

var idx = 0
func _on_timer_timeout() -> void:
	multimesh.set_instance_transform(idx, Transform3D(Basis().scaled(Vector3.ZERO), Vector3()))
	idx += 1
	if (idx % colAmount == 0):
		$hurtbox.position.z += rowGap
	if idx == multimesh.instance_count:
		queue_free()

func start_timer() -> void:
	$Timer.start()

func stop_timer() -> void:
	$Timer.stop()
