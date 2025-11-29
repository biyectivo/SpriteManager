if (point_in_rectangle(device_mouse_x(0), device_mouse_y(0), self.bbox_left, self.bbox_top, self.bbox_right, self.bbox_bottom)) {
	if (device_mouse_check_button(0, mb_right)) {
		var _w = sprite_get_width(transparent_gate);
		var _h = sprite_get_height(transparent_gate);
		draw_rectangle_color(self.x-_w/2, self.y-_h/2, self.x+_w/2, self.y+_h/2, c_white, c_white, c_white, c_white, false);
		draw_sprite(transparent_gate, 0, self.x, self.y);
	}
}