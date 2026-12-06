extends AnimatableBody2D

## Platform yang bergerak bolak-balik (ping-pong) dari posisi awalnya.
## Pakai di instance platform.tscn: atur `travel` (jarak tempuh, dalam piksel)
## dan `duration` (detik sekali jalan). `phase` (0..1) menggeser awal gerakan
## supaya beberapa platform tidak bergerak serempak.

@export var travel: Vector2 = Vector2(64, 0)
@export var duration: float = 2.0
@export_range(0.0, 1.0) var phase: float = 0.0

var _origin: Vector2
var _time: float = 0.0

func _ready() -> void:
	_origin = position
	_time = phase * duration * 2.0

func _physics_process(delta: float) -> void:
	_time += delta
	# Gerak sinus halus: 0 -> 1 -> 0, periode = 2 * duration.
	var t := (1.0 - cos(PI * _time / duration)) * 0.5
	position = _origin + travel * t
