
switch(room) {
	case room_Demo_1:
		self.timer++;
		break;
	case room_Demo_2:
		game_set_speed(keyboard_check(vk_control) ? 4 : 60, gamespeed_fps);
		break;
}