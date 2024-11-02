for (var _i=0; _i<self.hp; _i++) {
	draw_sprite_ext(spr_Heart, 0, 20 + 40*_i, 20, 0.2, 0.2, 0, c_white, 1);
}

if (self.hp <= 0) {
	draw_text(room_width/2, room_height/2, "Press ENTER to restart");
	if (keyboard_check_pressed(vk_enter)) game_restart();
}
//draw_text(10, 10, self.vertical_spd);