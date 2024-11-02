self.fsm.step();
self.fsm.transition();
self.am.step();

if (keyboard_check_pressed(ord("P"))) {
	self.am.toggle_pause();
}
if (keyboard_check_pressed(ord("S"))) {
	self.am.stop();
}