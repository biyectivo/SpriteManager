self.spd = 2; 

self.am = {
	"body": new SpriteManager("Body"),
	"head": new SpriteManager("Head"),
	"eyes": new SpriteManager("Eyes"),
	"hair": new SpriteManager("Hair")
};

self.animation_data = {
	"body": {sprite_index: undefined, image_index: undefined, image_xscale: undefined},
	"head": {sprite_index: undefined, image_index: undefined, image_xscale: undefined},
	"eyes": {sprite_index: undefined, image_index: undefined, image_xscale: undefined},
	"hair": {sprite_index: undefined, image_index: undefined, image_xscale: undefined},
};

self.am.body.add_state("Idle",		"South",		spr_Human_Male_Idle,			0,		4);
self.am.body.add_state("Idle",		"East",			spr_Human_Male_Idle,			4,		4);
self.am.body.add_state("Idle",		"North",		spr_Human_Male_Idle,			8,		4);
self.am.body.add_state("Idle",		"West",			spr_Human_Male_Idle,			12,		4);

self.am.head.add_state("Idle",		"South",		spr_Human_Male_Idle,			16,		4);
self.am.head.add_state("Idle",		"East",			spr_Human_Male_Idle,			20,		4);
self.am.head.add_state("Idle",		"North",		spr_Human_Male_Idle,			24,		4);
self.am.head.add_state("Idle",		"West",			spr_Human_Male_Idle,			28,		4);

self.am.eyes.add_state("Idle",		"South",		spr_Human_Male_Idle,			32,		4);
self.am.eyes.add_state("Idle",		"East",			spr_Human_Male_Idle,			36,		4);
self.am.eyes.add_state("Idle",		"North",		spr_Human_Male_Idle,			40,		4);
self.am.eyes.add_state("Idle",		"West",			spr_Human_Male_Idle,			44,		4);

self.am.hair.add_state("Idle",		"South",		spr_Human_Male_Idle,			48,		4);
self.am.hair.add_state("Idle",		"East",			spr_Human_Male_Idle,			52,		4);
self.am.hair.add_state("Idle",		"North",		spr_Human_Male_Idle,			56,		4);
self.am.hair.add_state("Idle",		"West",			spr_Human_Male_Idle,			60,		4);

self.am.body.add_state("Walk",		"South",		spr_Human_Male_Walk,			0,		6,7);
self.am.body.add_state("Walk",		"East",			spr_Human_Male_Walk,			6,		6,7);
self.am.body.add_state("Walk",		"North",		spr_Human_Male_Walk,			12,		6,7);
self.am.body.add_state("Walk",		"West",			spr_Human_Male_Walk,			18,		6,7);
self.am.head.add_state("Walk",		"South",		spr_Human_Male_Walk,			24,		6,7);
self.am.head.add_state("Walk",		"East",			spr_Human_Male_Walk,			30,		6,7);
self.am.head.add_state("Walk",		"North",		spr_Human_Male_Walk,			36,		6,7);
self.am.head.add_state("Walk",		"West",			spr_Human_Male_Walk,			42,		6,7);
self.am.eyes.add_state("Walk",		"South",		spr_Human_Male_Walk,			48,		6,7);
self.am.eyes.add_state("Walk",		"East",			spr_Human_Male_Walk,			54,		6,7);
self.am.eyes.add_state("Walk",		"North",		spr_Human_Male_Walk,			60,		6,7);
self.am.eyes.add_state("Walk",		"West",			spr_Human_Male_Walk,			66,		6,7);
self.am.hair.add_state("Walk",		"South",		spr_Human_Male_Walk,			72,		6,7);
self.am.hair.add_state("Walk",		"East",			spr_Human_Male_Walk,			78,		6,7);
self.am.hair.add_state("Walk",		"North",		spr_Human_Male_Walk,			84,		6,7);
self.am.hair.add_state("Walk",		"West",			spr_Human_Male_Walk,			90,		6,7);

self.facing = "South";
self.update_facing = function(_state = self.fsm.get_current_state_name(), _override=false) {
	var _facing = self.facing;
	if (keyboard_check(ord("S")))	self.facing = "South";
	if (keyboard_check(ord("D")))	self.facing = "East";
	if (keyboard_check(ord("W")))	self.facing = "North";
	if (keyboard_check(ord("A")))	self.facing = "West";
	
	if (_facing != self.facing || _override)	{
		self.am.body.set(_state, self.facing);
		self.am.head.set(_state, self.facing);
		self.am.eyes.set(_state, self.facing);
		self.am.hair.set(_state, self.facing);
	}
}

self.fsm = new StateMachine();
self.fsm.add("Idle", {
	"enter": function() {
		self.update_facing(,true);
	},					   
	"step": function() {   
		self.update_facing();
	},
	"leave": function() {
	},
});
self.fsm.add("Walk", {
	"enter": function() {
		self.update_facing(,true);
	},					   
	"step": function() {   
		self.update_facing();
		var _h = keyboard_check(ord("D"))-keyboard_check(ord("A"));
		var _v = keyboard_check(ord("S"))-keyboard_check(ord("W"));
		self.x += self.spd * _h;
		self.y += self.spd * _v;
	},
	"leave": function() {
	},
});

self.fsm.add_transition("Idle", "Walk", function() {
	return keyboard_check(ord("D")) || keyboard_check(ord("A")) || keyboard_check(ord("W")) || keyboard_check(ord("S"));
});

self.fsm.add_transition("Walk", "Idle", function() {
	return !(keyboard_check(ord("D")) || keyboard_check(ord("A")) || keyboard_check(ord("W")) || keyboard_check(ord("S")));
});

self.fsm.init("Idle");
self.am.body.set("Idle", self.facing);
self.am.head.set("Idle", self.facing);
self.am.eyes.set("Idle", self.facing);
self.am.hair.set("Idle", self.facing);