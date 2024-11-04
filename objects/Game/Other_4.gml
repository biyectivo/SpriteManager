
switch(room) {
	case room_Demo_1:
		self.timer = 0;
		if (time_source_exists(self.ts))	time_source_destroy(self.ts);
		self.ts = time_source_create(time_source_game, 60*4, time_source_units_frames, function() {
			if (random(1) < 0.6) {
				instance_create_layer(896, 384, "Instances", obj_Fruit, {direction: 180});
			}
			else {
				instance_create_layer(irandom_range(128, room_width-128), -64, "Instances", obj_Fruit, {direction: 270});
			}
		}, [], -1);
		time_source_start(self.ts);
		break;
	case room_Demo_2:
		break;
}