extends Control

# --- BAGIAN 1: DATABASE MAKANAN ---
# Kita simpan info setiap makanan di sini biar rapi.
# Kunci (Key) harus sesuai dengan nama yang nanti kita panggil.
var data_makanan = {
	"mie_aceh": {
		"nama": "Mie Aceh",
		"deskripsi": "Mie kuning tebal dengan irisan daging sapi/kambing, disajikan dalam sup kari pedas dan gurih khas Aceh. Ditaburi emping dan acar.",
		"img": "res://assets/makanan/mie_aceh.png",
		"audio": "res://assets/audio/makanan/mie_aceh.mp3"
	},
	"rendang": {
		"nama": "Rendang",
		"deskripsi": "Masakan daging sapi asli Minangkabau. Dimasak lama dengan santan dan aneka rempah hingga kering, berwarna cokelat gelap, dan kaya rasa.",
		"img": "res://assets/makanan/rendang.png",
		"audio": "res://assets/audio/makanan/rendang.mp3"
	},
	"pempek": {
		"nama": "Pempek Kapal Selam",
		"deskripsi": "Makanan khas Palembang dari olahan ikan dan tepung sagu. Varian Kapal Selam berisi telur, disajikan dengan kuah cuko hitam pedas asam.",
		"img": "res://assets/makanan/pempek_kapal_selam.png",
		"audio": "res://assets/audio/makanan/pempek_kapal_selam.mp3"
	},
	"kerak_telor": {
		"nama": "Kerak Telor",
		"deskripsi": "Jajanan ikonik Betawi (Jakarta). Terbuat dari beras ketan dan telur yang dimasak di wajan tanpa minyak, ditaburi serundeng kelapa gurih.",
		"img": "res://assets/makanan/kerak_telor.png",
		"audio": "res://assets/audio/makanan/kerak_telor.mp3"
	},
	"gudeg": {
		"nama": "Gudeg Komplit",
		"deskripsi": "Makanan manis khas Yogyakarta dari nangka muda yang dimasak santan berjam-jam. Disajikan dengan ayam opor, telur, dan krecek pedas.",
		"img": "res://assets/makanan/gudeg_komplit.png",
		"audio": "res://assets/audio/makanan/gudeg_komplit.mp3"
	},
	"rawon": {
		"nama": "Rawon",
		"deskripsi": "Sup daging sapi khas Jawa Timur dengan kuah berwarna hitam pekat yang unik. Warna hitam ini berasal dari bumbu kluwek.",
		"img": "res://assets/makanan/rawon.png",
		"audio": "res://assets/audio/makanan/rawon.mp3"
	},
	"sate_lilit": {
		"nama": "Sate Lilit",
		"deskripsi": "Sate varian khas Bali. Daging cincang berbumbu dililitkan pada batang serai atau bambu, lalu dibakar. Aromanya sangat harum.",
		"img": "res://assets/makanan/sate_lilit.png",
		"audio": "res://assets/audio/makanan/sate_lilit.mp3"
	},
	"taliwang": {
		"nama": "Ayam Taliwang",
		"deskripsi": "Ayam bakar pedas khas Lombok (NTB). Menggunakan ayam kampung muda yang dibakar dengan bumbu cabai super pedas dan terasi.",
		"img": "res://assets/makanan/ayam_taliwang.png",
		"audio": "res://assets/audio/makanan/ayam_taliwang.mp3"
	},
	"coto": {
		"nama": "Coto Makassar",
		"deskripsi": "Soto daging dari Sulawesi Selatan. Kuahnya kental gurih karena memakai kacang tanah sangrai. Wajib dimakan bersama Buras/Ketupat.",
		"img": "res://assets/makanan/coto_makasar.png",
		"audio": "res://assets/audio/makanan/coto_makassar.mp3"
	},
	"papeda": {
		"nama": "Papeda & Ikan Kuah Kuning",
		"deskripsi": "Makanan pokok Maluku dan Papua dari sagu yang teksturnya lengket seperti lem. Disantap dengan menyeruput Ikan Kuah Kuning segar.",
		"img": "res://assets/makanan/papeda_ikan_kuah_kuning.png",
		"audio": "res://assets/audio/makanan/papeda_ikan_kuah_kuning.mp3"
	}
}

# --- BAGIAN 2: INIT & KONEKSI ---

# Kita ambil referensi node UI biar gampang dipanggil
@onready var panel_overlay = $PanelOverlay
@onready var img_makanan = $PanelOverlay/KotakInfo/ImgMakanan
@onready var lbl_penjelasan = $PanelOverlay/KotakInfo/LblPenjelasan
@onready var audio_penjelasan = $PanelOverlay/KotakInfo/AudioPenjelasan
# Tambahan SFX Player (Nanti kita bikin nodenya kalau belum ada)
# @onready var sfx_click = $SFX_Click 

func _ready():
	# Sembunyikan panel saat mulai
	panel_overlay.visible = false
	
	# Hubungkan Tombol Back
	$BtnBack.pressed.connect(_on_btn_back_pressed)
	
	# Hubungkan Tombol Close di Panel
	$PanelOverlay/KotakInfo/BtnClose.pressed.connect(_on_btn_close_pressed)

	# --- HUBUNGKAN 10 TOMBOL MAKANAN ---
	# Pastikan nama node tombol di Godot SAMA PERSIS dengan jalur ini:
	
	$GridContainer/Btn_MieAceh.pressed.connect(tampilkan_info.bind("mie_aceh"))
	$GridContainer/Btn_Rendang.pressed.connect(tampilkan_info.bind("rendang"))
	$GridContainer/Btn_Pempek.pressed.connect(tampilkan_info.bind("pempek"))
	$GridContainer/Btn_KerakTelor.pressed.connect(tampilkan_info.bind("kerak_telor"))
	$GridContainer/Btn_Gudeg.pressed.connect(tampilkan_info.bind("gudeg"))
	$GridContainer/Btn_Rawon.pressed.connect(tampilkan_info.bind("rawon"))
	$GridContainer/Btn_SateLilit.pressed.connect(tampilkan_info.bind("sate_lilit"))
	$GridContainer/Btn_Taliwang.pressed.connect(tampilkan_info.bind("taliwang"))
	$GridContainer/Btn_Coto.pressed.connect(tampilkan_info.bind("coto"))
	$GridContainer/Btn_Papeda.pressed.connect(tampilkan_info.bind("papeda"))


# --- BAGIAN 3: LOGIKA TAMPILKAN INFO ---

func tampilkan_info(kunci_makanan):
	$SFX_Player.play()
	print("Menampilkan info: " + kunci_makanan)
	
	# 1. Ambil data dari variabel data_makanan
	var data = data_makanan[kunci_makanan]
	
	# 2. Update Gambar & Teks
	img_makanan.texture = load(data["img"])
	lbl_penjelasan.text = data["deskripsi"] # Bisa ganti jadi data["nama"] + "\n\n" + data["deskripsi"]
	
	# 3. Putar Suara Penjelasan
	audio_penjelasan.stream = load(data["audio"])
	audio_penjelasan.play()
	
	# 4. Munculkan Panel
	panel_overlay.visible = true


# --- BAGIAN 4: LOGIKA TOMBOL LAIN ---

func _on_btn_close_pressed():
	# Matikan suara penjelasan
	audio_penjelasan.stop()
	# Sembunyikan panel
	panel_overlay.visible = false

func _on_btn_back_pressed():
	# Kembali ke Main Menu
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
