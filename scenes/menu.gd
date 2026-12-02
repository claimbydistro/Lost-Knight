extends Control

# Animasi dan efek untuk main menu:
# - fade-in saat menu muncul
# - judul naik-turun pelan
# - tombol membesar + terang saat di-hover atau difokus (mouse maupun keyboard)

@onready var title_block = $TitleBlock
@onready var buttons = $Buttons
@onready var tap_sound = $TapSound

var button_tweens = {}

func _ready():
	# Fade-in.
	modulate.a = 0.0
	create_tween().tween_property(self, "modulate:a", 1.0, 0.8)

	# Judul bergerak naik-turun pelan (relatif terhadap posisi awal).
	var bob = create_tween().set_loops()
	bob.tween_property(title_block, "position:y", -8.0, 1.8).as_relative().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	bob.tween_property(title_block, "position:y", 8.0, 1.8).as_relative().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

	# Scale tombol berporos di tengah.
	for button in buttons.get_children():
		button.pivot_offset = button.custom_minimum_size / 2.0

	# Fokus awal di tombol Start supaya menu bisa dipakai dengan keyboard (panah + Enter/Space).
	# Dilakukan sebelum sinyal disambungkan supaya tidak ada bunyi "tap" saat menu baru muncul.
	var start_button = buttons.get_node("Start")
	start_button.grab_focus()
	_highlight(start_button, true)

	for button in buttons.get_children():
		button.mouse_entered.connect(button.grab_focus)
		button.focus_entered.connect(_on_button_focus.bind(button, true))
		button.focus_exited.connect(_on_button_focus.bind(button, false))

func _on_button_focus(button: Control, active: bool):
	if active:
		tap_sound.play()
	_highlight(button, active)

func _highlight(button: Control, active: bool):
	var old_tween = button_tweens.get(button)
	if old_tween and old_tween.is_valid():
		old_tween.kill()

	var tween = create_tween().set_parallel(true).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.tween_property(button, "scale", Vector2.ONE * (1.08 if active else 1.0), 0.15)
	tween.tween_property(button, "modulate", Color(1.25, 1.25, 1.25) if active else Color.WHITE, 0.15)
	button_tweens[button] = tween
