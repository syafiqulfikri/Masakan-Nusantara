extends Control

# --- BAGIAN 1: DATABASE SOAL ---
# Kita buat array berisi 10 pertanyaan.
# "jawaban": Angka 0 berarti A, 1 berarti B, 2 berarti C, 3 berarti D.
var database_soal = [
	{
		"img": "res://assets/makanan/mie_aceh.png",
		"soal": "Mie tebal dengan kuah kari pedas ini berasal dari daerah mana?",
		"opsi": ["Aceh", "Medan", "Padang", "Lampung"],
		"jawaban": 0 # A (Aceh)
	},
	{
		"img": "res://assets/makanan/rendang.png",
		"soal": "Masakan daging sapi yang dinobatkan sebagai makanan terenak di dunia adalah...",
		"opsi": ["Gulai", "Rendang", "Semur", "Rawon"],
		"jawaban": 1 # B (Rendang)
	},
	{
		"img": "res://assets/makanan/pempek_kapal_selam.png",
		"soal": "Apa nama varian Pempek yang berisi telur utuh di dalamnya?",
		"opsi": ["Lenjer", "Adaan", "Kulit", "Kapal Selam"],
		"jawaban": 3 # D (Kapal Selam)
	},
	{
		"img": "res://assets/makanan/kerak_telor.png",
		"soal": "Kerak Telor adalah jajanan ikonik dari suku...",
		"opsi": ["Sunda", "Jawa", "Betawi", "Madura"],
		"jawaban": 2 # C (Betawi)
	},
	{
		"img": "res://assets/makanan/gudeg_komplit.png",
		"soal": "Bahan utama pembuatan Gudeg Jogja adalah...",
		"opsi": ["Nangka Muda", "Rebung", "Pepaya Muda", "Labu Siam"],
		"jawaban": 0 # A (Nangka Muda)
	},
	{
		"img": "res://assets/makanan/rawon.png",
		"soal": "Bumbu apa yang membuat kuah Rawon berwarna hitam pekat?",
		"opsi": ["Kecap Manis", "Tinta Cumi", "Kluwek", "Arang"],
		"jawaban": 2 # C (Kluwek)
	},
	{
		"img": "res://assets/makanan/sate_lilit.png",
		"soal": "Sate Lilit khas Bali biasanya dililitkan pada batang...",
		"opsi": ["Lidi Kelapa", "Bambu Tipis", "Batang Serai", "Kayu Manis"],
		"jawaban": 2 # C (Batang Serai)
	},
	{
		"img": "res://assets/makanan/ayam_taliwang.png",
		"soal": "Ayam Taliwang yang pedas ini berasal dari pulau...",
		"opsi": ["Bali", "Lombok", "Flores", "Sumbawa"],
		"jawaban": 1 # B (Lombok)
	},
	{
		"img": "res://assets/makanan/coto_makasar.png",
		"soal": "Pasangan wajib saat menyantap Coto Makassar adalah...",
		"opsi": ["Nasi Uduk", "Lontong", "Buras/Ketupat", "Roti"],
		"jawaban": 2 # C (Buras)
	},
	{
		"img": "res://assets/makanan/papeda_ikan_kuah_kuning.png",
		"soal": "Papeda terbuat dari bahan dasar...",
		"opsi": ["Tepung Beras", "Sagu", "Jagung", "Singkong"],
		"jawaban": 1 # B (Sagu)
	}
]

# --- BAGIAN 2: VARIABEL & NODE ---

var skor = 0
var indeks_soal_saat_ini = 0

# Ambil Referensi Node UI
@onready var lbl_skor = $LblSkor
@onready var img_soal = $WadahSoal/ImgSoal
@onready var txt_soal = $WadahSoal/TxtSoal

@onready var btn_a = $WadahJawaban/BtnA
@onready var btn_b = $WadahJawaban/BtnB
@onready var btn_c = $WadahJawaban/BtnC
@onready var btn_d = $WadahJawaban/BtnD

# Node Panel Game Over
@onready var panel_game_over = $PanelGameOver
@onready var lbl_judul_akhir = $PanelGameOver/LblJudul
@onready var lbl_skor_akhir = $PanelGameOver/LblSkorAkhir

# Audio
@onready var sfx_player = $SFX_Player


# --- BAGIAN 3: FUNGSI UTAMA ---

func _ready():
	# Acak urutan soal biar gak bosan (Opsional)
	# database_soal.shuffle() 
	
	panel_game_over.visible = false # Sembunyikan panel tamat
	tampilkan_soal() # Mulai soal pertama
	
	# Hubungkan Tombol Jawaban
	# Kita pakai .bind(0) supaya fungsi tahu tombol mana yang dipencet (0=A, 1=B, dst)
	btn_a.pressed.connect(cek_jawaban.bind(0))
	btn_b.pressed.connect(cek_jawaban.bind(1))
	btn_c.pressed.connect(cek_jawaban.bind(2))
	btn_d.pressed.connect(cek_jawaban.bind(3))
	
	# Hubungkan Tombol Game Over
	$PanelGameOver/BtnRestart.pressed.connect(_on_restart_pressed)
	$PanelGameOver/BtnMenu.pressed.connect(_on_menu_pressed)


func tampilkan_soal():
	# Cek apakah soal sudah habis?
	if indeks_soal_saat_ini >= database_soal.size():
		game_over()
		return

	# Ambil data soal
	var data = database_soal[indeks_soal_saat_ini]
	
	# Update UI
	img_soal.texture = load(data["img"])
	txt_soal.text = data["soal"]
	
	# Update Teks Tombol
	btn_a.text = "A. " + data["opsi"][0]
	btn_b.text = "B. " + data["opsi"][1]
	btn_c.text = "C. " + data["opsi"][2]
	btn_d.text = "D. " + data["opsi"][3]


func cek_jawaban(jawaban_pemain):
	var kunci_jawaban = database_soal[indeks_soal_saat_ini]["jawaban"]
	
	if jawaban_pemain == kunci_jawaban:
		# JAWABAN BENAR
		skor += 10
		lbl_skor.text = "Skor: " + str(skor)
		sfx_player.stream = load("res://assets/audio/sfx/correct.wav")
		print("Benar!")
	else:
		# JAWABAN SALAH
		sfx_player.stream = load("res://assets/audio/sfx/incorrect.wav")
		print("Salah!")
	
	sfx_player.play()
	
	# Lanjut ke soal berikutnya
	indeks_soal_saat_ini += 1
	tampilkan_soal()


func game_over():
	# Tampilkan Panel
	panel_game_over.visible = true
	lbl_skor_akhir.text = "Nilai Kamu: " + str(skor)
	
	# Logika Bintang / Kata-kata penyemangat
	if skor == 100:
		lbl_judul_akhir.text = "SEMPURNA! ⭐⭐⭐"
		sfx_player.stream = load("res://assets/audio/sfx/correct.wav") # Bunyi menang
	elif skor >= 70:
		lbl_judul_akhir.text = "HEBAT! ⭐⭐"
	else:
		lbl_judul_akhir.text = "BELAJAR LAGI YUK! ⭐"
	
	sfx_player.play()


# --- BAGIAN 4: NAVIGASI ---

func _on_restart_pressed():
	# Reset game, muat ulang scene ini
	get_tree().reload_current_scene()

func _on_menu_pressed():
	# Kembali ke main menu
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
