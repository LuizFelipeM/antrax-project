tool
extends Spatial
class_name IsoCamera
#Iso camera system

onready var camera: Camera = $IsometricCamera
var player: KinematicBody

const SCROLL_SPEED = 10
var UP:bool = false
var DOWN:bool = false
var LEFT:bool = false
var RIGHT:bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_as_toplevel(true)
	yield(owner, "ready")
	player = owner
	
func _get_configuration_warning() -> String:
	return "Missing player node" if not player else ""

func _input(event):
	if event is InputEventMouseMotion:
		#rotations
		if event.button_mask&(BUTTON_MASK_MIDDLE+BUTTON_MASK_RIGHT):
			self.rotate(Vector3(0, 1,0),event.relative.x * -0.002)
		#scroll
		if event.position.x==0:			
			LEFT=true
		elif event.position.x>OS.window_size.x-5:			
			RIGHT=true
		else:
			LEFT = false
			RIGHT = false 		
			
		if event.position.y==0:
			UP=true
		elif event.position.y>OS.window_size.y-5:
			DOWN=true
		else:
			UP=false
			DOWN=false 
	#zoom
	if event is InputEventMouseButton:
		if event.is_pressed():
			# zoom in
			if event.button_index == BUTTON_WHEEL_DOWN:
				#zoom
				if $IsometricCamera.size<18:
					$IsometricCamera.size+=0.5
			# zoom out
			if event.button_index == BUTTON_WHEEL_UP:
				if $IsometricCamera.size>6:
					$IsometricCamera.size-=0.5
			
			
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	#scroll (with keyboard)
	if Input.is_key_pressed(KEY_W) or UP:		
		self.translate(Vector3(0,0,-SCROLL_SPEED*delta))
		
	if Input.is_key_pressed(KEY_S) or DOWN:		
		self.translate(Vector3(0,0,SCROLL_SPEED*delta))
		
	if (Input.is_key_pressed(KEY_A) or LEFT):		
		self.translate(Vector3(-SCROLL_SPEED*delta,0,0))
	if (Input.is_key_pressed(KEY_D) or RIGHT):		
		self.translate(Vector3(SCROLL_SPEED*delta,0,0))
	#rotation (with keyboard)
	if Input.is_key_pressed(KEY_Q):
		self.rotate(Vector3(0, 1,0),1*delta)
	if Input.is_key_pressed(KEY_E):
		self.rotate(Vector3(0, 1,0),-1*delta)
