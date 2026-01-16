extends Control

# Tham chiếu các Node UI
@onready var name_input = $CenterContainer/VBoxContainer/HBoxContainer/LineEdit
@onready var university_select = $CenterContainer/VBoxContainer/HBoxContainer2/OptionButton
@onready var major_select = $CenterContainer/VBoxContainer/HBoxContainer3/OptionButton

# Hàm được gọi khi Scene sẵn sàng
func _ready():
	pass # Hiện tại chưa cần làm gì ở đây

# Hàm khi nút "Xác nhận" được bấm
func _on_confirm_button_pressed():
	var player_name = name_input.text
	var selected_university = university_select.get_item_text(university_select.selected)
	var selected_major = major_select.get_item_text(major_select.selected)

	# Lưu thông tin người chơi vào một Singleton (Global Script)
	# Chúng ta sẽ tạo Singleton ở BƯỚC 5
	GlobalData.player_name = player_name
	GlobalData.university = selected_university
	GlobalData.major = selected_major

	print("Thông tin người chơi: ", GlobalData.player_name, ", ", GlobalData.university, ", ", GlobalData.major)

	# Chuyển sang Scene Email Thông báo
	get_tree().change_scene_to_file("res://email_scene.tscn") # Đặt tên file này cho Scene Email
