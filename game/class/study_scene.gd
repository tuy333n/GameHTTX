extends Control

# Danh sách các câu thoại sinh động khi đi học
var study_lines = [
	"Tiết 1: Toán giải tích bắt đầu...",
	"Công thức này nhìn như mật mã vậy.",
	"Bạn đang cố gắng không gục ngã trên bàn.",
	"Giảng viên nhìn về phía bạn... Hú hồn!",
	"Ghi chép: 'Học, học nữa, học mãi...'",
	"Tiếng chuông tan tiết vang lên cứu rỗi!"
]

var line_index = 0

func _ready():
	# Đảm bảo nút tan học ẩn lúc mới vào
	$FinishBtn.hide()
	# Cập nhật thông tin cơ bản nếu cần
	print("Đang học tại: ", GlobalData.university)

func _on_timer_timeout():
	if line_index < study_lines.size():
		create_floating_text(study_lines[line_index])
		line_index += 1
	else:
		# Kết thúc buổi học
		$Timer.stop()
		$FinishBtn.show()

# Hàm tạo chữ bay sinh động
func create_floating_text(txt: String):
	var label = Label.new()
	label.text = txt
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	
	# Chỉnh font chữ to hơn một chút cho đẹp
	label.add_theme_font_size_override("font_size", 24)
	
	$FlashLog.add_child(label)
	
	# HIỆU ỨNG: Chữ hiện dần ra -> Trượt lên -> Mờ đi rồi biến mất
	var tween = create_tween()
	label.modulate.a = 0 # Ban đầu trong suốt
	
	# 1. Hiện rõ trong 0.3s
	tween.tween_property(label, "modulate:a", 1.0, 0.3)
	# 2. Giữ nguyên 0.5s để người chơi đọc
	tween.tween_interval(0.5)
	# 3. Vừa trượt lên vừa mờ đi rồi tự xóa
	tween.tween_property(label, "modulate:a", 0.0, 0.5)
	tween.parallel().tween_property(label, "position:y", label.position.y - 30, 0.5)
	
	# Xóa label sau khi xong hiệu ứng để tránh nặng máy
	tween.tween_callback(label.queue_free)

func _on_finish_btn_pressed():
	# Quay lại màn hình quản lý chính
	get_tree().change_scene_to_file("res://game_play.tscn")
