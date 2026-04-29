## A Raycast3D with basic one target detection, and OnEntered - OnLeave implementation.    By me :>
##
## Warning: Do not change any of the code unless necessary
extends RayCast3D
class_name StandardRayCast3D

## The name of the class to be checked
@export var targetClass : Script

## The signal name thats supposed to be emitted upon the target being recognized
@export var onDetectedEmit : String

## The signal name thats supposed to be emitted upon the ray leaving contact with the target.
@export var onLeaveEmit : String

var doOnce := false
var target : Node = Node.new()

func _ready() -> void:
	assert(targetClass != null, "Target class of StandardRayCast3D cannot be empty")

func _physics_process(delta: float) -> void:
	var currentTarget : Node = get_collider()
	
	if(is_instance_of(currentTarget, targetClass) and doOnce == false):
		target = get_collider()
		target.emit_signal(onDetectedEmit)
		doOnce = true
	
	elif(!is_instance_of(currentTarget, targetClass) and doOnce == true):
		if is_instance_valid(target):
			target.emit_signal(onLeaveEmit)
		target = null
		doOnce = false
