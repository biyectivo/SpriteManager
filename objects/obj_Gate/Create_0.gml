self.am = new SpriteManager();
self.am.add_state("Closed", "", spr_Gate, 0, 4, 5,, false);
self.am.add_state("Opened", "", spr_Gate, 3, 4, 5, -1, false);
self.image_index = 3;
self.lock = true;

self.toggle = function() {
	if (self.lock) {
		self.am.set("Opened", "");
		self.lock = false;
	}
	else {
		self.am.set("Closed", "");
		self.lock = true;
	}
}