extends Control

# --- 1. BIẾN DỮ LIỆU ---
var max_energy := 50
var energy := 50
var day := 1

# --- 2. THAM CHIẾU NODE (Kiểm tra kỹ tên node sau dấu $ nhé) ---
@onready var status_label = $VBoxContainer/Label
@onready var log_label = $VBoxContainer/Label2
@onready var energy_bar = $VBoxContainer/EnergyBar

# --- 3. KHỞI TẠO ---
func _ready():
	if energy_bar:
		energy_bar.max_value = max_energy
	update_ui("Bắt đầu ngày mới!")

# --- 4. HÀM CẬP NHẬT GIAO DIỆN ---
func update_ui(message: String):
	if status_label:
		status_label.text = "Ngày %d | Năng lượng: %d / %d" % [day, energy, max_energy]
	
	if log_label:
		log_label.text = message
		
	if energy_bar:
		energy_bar.value = energy
		# Đổi màu thanh ProgressBar
		var style = energy_bar.get_theme_stylebox("fill") as StyleBoxFlat
		if style:
			style.bg_color = Color.GREEN if energy > 1 else Color.RED

# --- 5. HÀM XỬ LÝ NĂNG LƯỢNG (Hàm này cực kỳ quan trọng) ---
func spend_energy(amount: int, action_name: String):
	if energy < amount:
		update_ui("Bạn quá mệt để %s!" % action_name)
		return
	
	energy -= amount
	update_ui("Bạn đã %s (-%d năng lượng)" % [action_name, amount])
	
	# ĐÃ XÓA: Phần tự động gọi _qua_ngay_moi() ở đây để người chơi tự bấm nút

# --- 6. HÀM SANG NGÀY (Gọi khi bấm nút) ---
func _on_next_day_button_pressed():
	day += 1
	energy = max_energy # Hồi phục đầy năng lượng
	update_ui("Chào buổi sáng ngày %d! Năng lượng đã hồi phục." % day)

# --- 7. CÁC NÚT BẤM HÀNH ĐỘNG ---
func _on_study_pressed():
	spend_energy(30, "đi học") 

func _on_work_pressed():
	spend_energy(20, "đi làm")
	
func _on_play_pressed():
	spend_energy(10, "đi chơi")

func _on_eat_pressed():
	if energy < max_energy:
		energy += 15
		update_ui("Bạn ăn uống và hồi phục 15 năng lượng")
	else:
		update_ui("Năng lượng đã đầy, không cần ăn thêm.")


func _on_quit_button_pressed():
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 0.5)
	await tween.finished
	get_tree().change_scene_to_file("res://menu/menu_main.tscn.tscn")
