
switch(room) {
	case room_Demo_1:
		
		break;
	case room_Demo_2:
	
		var _w = display_get_gui_width();
		var _h = display_get_gui_height();
		var _total_w = 160;
		
	
		var _height = 45;
		var _bottom_margin = 10;

		draw_set_alpha(0.8);
		draw_roundrect_color(_w/2 - _total_w/2, _h-_height-_bottom_margin, _w/2 + _total_w/2, _h-_bottom_margin, #25131A, #25131A, false);
		draw_set_alpha(1);
		
		
		var _x0 = _w/2 - _total_w/2;
		var _spacing = 5;
		var _margin = 7;
		var _n = array_length(obj_Human.inventory);
		
		var _x1 = _x0 + _margin;
		var _width = (_total_w - 2 * _margin - (_n-1) * _spacing)/_n;
		
		
	
		for (var _i=0; _i<_n; _i++) {
			var _x2 = _x1 + _width;
			draw_rectangle_color(_x1, _h-_height-_bottom_margin+_margin, _x2, _h-_bottom_margin-_margin, #7D7071, #7D7071, #7D7071, #7D7071, false);
			if (point_in_rectangle(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), _x1, _h-_height-_bottom_margin+_margin, _x2, _h-_bottom_margin-_margin)) {
				draw_rectangle_color(_x1, _h-_height-_bottom_margin+_margin, _x2, _h-_bottom_margin-_margin, c_white, c_white, c_white, c_white, true);
				if (obj_Human.inventory[_i] != undefined) {
					draw_set_font(fnt_Test);
					draw_set_halign(fa_center);
					draw_set_valign(fa_bottom);
					//draw_text(_x1 + (_x2-_x1)/2, _h-35, obj_Human.inventory[_i].name);
					draw_text(_w/2, _h-_height-_bottom_margin, obj_Human.inventory[_i].name);
					
					// callback
					if (device_mouse_check_button_pressed(0, mb_left)) {
						obj_Human.inventory[_i].callback();
					}
					
					// drop
					if (device_mouse_check_button_pressed(0, mb_right)) {
						if (obj_Human.inventory[_i].worn)		unwear(obj_Human,  obj_Human.inventory[_i].type);
						mark_unworn(obj_Human, obj_Human.inventory[_i].key);
						var _dir = irandom_range(20, 30);
						var _angle = irandom_range(0, 359);
						var _dx = lengthdir_x(_dir, _angle);
						var _dy = lengthdir_y(_dir, _angle);
						instance_create_layer(obj_Human.x + _dx, obj_Human.y + _dy, "Items", obj_Item, {key: obj_Human.inventory[_i].key})
						obj_Human.inventory[_i] = undefined;
					}
				}
			}
			
			// Icon
			if (obj_Human.inventory[_i] != undefined) {
				draw_sprite_ext(spr_Items, obj_Human.inventory[_i].image_idx, _x1 + (_x2-_x1)/2 + 1, _h-35, 2, 2, 0, c_white, 1);
				if (obj_Human.inventory[_i].worn) {
					draw_rectangle_color(_x1, _h-_height-_bottom_margin+_margin, _x2, _h-_bottom_margin-_margin, c_lime, c_lime, c_lime, c_lime, true);
				}
			}
			
			_x1 += (_width + _spacing);
		}
		
		// Show sprites
		
		
		
		
		draw_set_font(fnt_Test);
		draw_set_halign(fa_center);
		draw_set_valign(fa_top);
		draw_text_color(display_get_gui_width()/2, 0, "SpriteMan "+SPRITEMAN_VERSION+" by manta ray\nAn easy to use sprite animation manager for Gamemaker / Demo\nControls: [WASD] move [E] attack [LMB] pickup/wear/unwear [RMB] drop", c_white, c_white, c_white, c_white, 1);
		draw_text_color(display_get_gui_width()/2, display_get_gui_height()-20, "Hold [RMB] over player / gate to see original sprite", c_white, c_white, c_white, c_white, 1);
		break;
}