//self.image_xscale = 2;
//self.image_yscale = 2;
self.am = new SpriteManager();


self.am.add_state("0", "Right",		spr_Test_White,		0, 3, 50);
self.am.add_state("0", "Left",		spr_Test_White,		3, 3, 30);
self.am.add_state("1", "Right",		spr_Test_Red,		0, 6, 20);
self.am.add_state("1", "Left",		spr_Test_Red,		0, 6, 20,,,true);
self.am.add_state("2", "Right",		spr_Test_White,		0,, 20, 2, false);
self.am.add_state("2", "Left",		spr_Test_White,		0,, 20, 2);
self.am.add_state("3", "Right",		spr_Test_Red,		0, 6, 20, -1);
self.am.add_state("3", "Left",		spr_Test_Red,		5, 6, 20,-1,,true);
self.am.add_state("4", "Right",		spr_Test_Red,		0, 6, 20, -1,false);
self.am.add_state("4", "Left",		spr_Test_Red,		5, 6, 20,-1,false,true);
self.am.add_state("5", "Right",		spr_Test_White,		0, 6, 20);
self.am.add_state("5", "Left",		spr_Test_White,		0, 6, 20);

self.am.get("5", "Left").loop_boomerang = true;

self.am.add_callback("1", "Right", 1, function() {
	audio_play_sound(snd_Ding, 100, false);
}, true);


self.num_states = array_length(self.am.states)/2;

self.curr_state = 4;
self.curr_dir = "Right";

self.am.set(self.curr_state, self.curr_dir);


self.cycle_state = function() {
	self.curr_state = (self.curr_state + 1) % self.num_states;
	self.am.set(self.curr_state, self.curr_dir);
}

self.cycle_dir = function() {
	self.curr_dir = self.curr_dir == "Right" ? "Left" : "Right";
	self.am.set(self.curr_state, self.curr_dir);
}

self.animation_data = undefined; // for storing the resulting struct and drawing individually