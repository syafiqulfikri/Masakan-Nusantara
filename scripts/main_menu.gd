extends Control

# --- BAGIAN 1: DEFINISI VARIABEL ---
# Jalur ke scene lain
var scene_materi = "res://scenes/materi.tscn"
var scene_game = "res://scenes/game.tscn"

# --- BAGIAN 2: FUNGSI UTAMA (Saat game mulai) ---
func _ready():
	# PERHATIAN: Pastikan nama node tombolmu di Scene sama persis dengan ini:
	# "BtnGame", "BtnMateri", "BtnExit"
	
	# Hubungkan tombol (tanpa VBoxContainer)
	$BtnGame.pressed.connect(_on_btn_game_pressed)
	$BtnMateri.pressed.connect(_on_btn_materi_pressed)
	$BtnExit.pressed.connect(_on_btn_exit_pressed)

# --- BAGIAN 3: AKSI TOMBOL ---

func _on_btn_game_pressed():
	print("Pindah ke Game...")
	get_tree().change_scene_to_file(scene_game)

func _on_btn_materi_pressed():
	print("Pindah ke Materi...")
	get_tree().change_scene_to_file(scene_materi)

func _on_btn_exit_pressed():
	print("Keluar Game...")
	get_tree().quit()
