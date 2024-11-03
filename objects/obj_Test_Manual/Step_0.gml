self.animation_data = self.am.step(true);
//self.am.step();
if (keyboard_check_pressed(vk_right))	self.cycle_state();
if (keyboard_check_pressed(vk_down))	self.cycle_dir();
if (keyboard_check_pressed(vk_escape))	game_restart();