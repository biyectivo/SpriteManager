var _close = distance_to_object(obj_Human) < 24;
if (point_in_rectangle(device_mouse_x(0), device_mouse_y(0), self.bbox_left, self.bbox_top, self.bbox_right, self.bbox_bottom)) {
	draw_set_font(fnt_Test);
	draw_set_halign(fa_center);
	draw_set_valign(fa_top);
	draw_set_color(_close ? c_white : c_gray);
	draw_text(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0)-20, self.data.name);
	
	if (_close && device_mouse_check_button_pressed(0, mb_left)) {
		var _n = array_length(obj_Human.inventory);
		var _i=0;
		while (_i<_n && obj_Human.inventory[_i] != undefined) _i++;
		if (_i<_n) {
			variable_struct_set(self.data, "owner", obj_Human);
			obj_Human.inventory[_i] = self.data;
			instance_destroy();
		}
	}
}