self.spd = 2; 
self.inventory = array_create(4,undefined);

self.am = {
	"body": new SpriteManager("Body"),
	"head": new SpriteManager("Head"),
	"eyes": new SpriteManager("Eyes"),
	"hair": new SpriteManager("Hair"),
	
	"chest": new SpriteManager("Chest"),
	"helmet": new SpriteManager("Helmet"),
	"legs": new SpriteManager("Legs"),
	"gloves": new SpriteManager("Gloves"),
	"boots": new SpriteManager("Boots"),
	
	"weapon": new SpriteManager("Weapon"),
};

self.animation_data = {
	"body": {sprite_index: undefined, image_idx: undefined, image_xscale: undefined},
	"head": {sprite_index: undefined, image_idx: undefined, image_xscale: undefined},
	"eyes": {sprite_index: undefined, image_idx: undefined, image_xscale: undefined},
	"hair": {sprite_index: undefined, image_idx: undefined, image_xscale: undefined},
	
	"chest": {sprite_index: undefined, image_idx: undefined, image_xscale: undefined},
	"helmet": {sprite_index: undefined, image_idx: undefined, image_xscale: undefined},
	"legs": {sprite_index: undefined, image_idx: undefined, image_xscale: undefined},
	"gloves": {sprite_index: undefined, image_idx: undefined, image_xscale: undefined},
	"boots": {sprite_index: undefined, image_idx: undefined, image_xscale: undefined},
	
	"weapon": {sprite_index: undefined, image_idx: undefined, image_xscale: undefined},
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

self.am.chest.add_state("Idle",		"South",		undefined,	0, 1);
self.am.chest.add_state("Idle",		"East",			undefined,	0, 1);
self.am.chest.add_state("Idle",		"North",		undefined,	0, 1);
self.am.chest.add_state("Idle",		"West",			undefined,	0, 1);

self.am.helmet.add_state("Idle",	"South",		undefined,	0, 1);
self.am.helmet.add_state("Idle",	"East",			undefined,	0, 1);
self.am.helmet.add_state("Idle",	"North",		undefined,	0, 1);
self.am.helmet.add_state("Idle",	"West",			undefined,	0, 1);

self.am.legs.add_state("Idle",		"South",		undefined,	0, 1);
self.am.legs.add_state("Idle",		"East",			undefined,	0, 1);
self.am.legs.add_state("Idle",		"North",		undefined,	0, 1);
self.am.legs.add_state("Idle",		"West",			undefined,	0, 1);

self.am.gloves.add_state("Idle",	"South",		undefined,	0, 1);
self.am.gloves.add_state("Idle",	"East",			undefined,	0, 1);
self.am.gloves.add_state("Idle",	"North",		undefined,	0, 1);
self.am.gloves.add_state("Idle",	"West",			undefined,	0, 1);

self.am.boots.add_state("Idle",		"South",		undefined,	0, 1);
self.am.boots.add_state("Idle",		"East",			undefined,	0, 1);
self.am.boots.add_state("Idle",		"North",		undefined,	0, 1);
self.am.boots.add_state("Idle",		"West",			undefined,	0, 1);

self.am.weapon.add_state("Idle",		"South",		undefined,	0, 1);
self.am.weapon.add_state("Idle",		"East",			undefined,	0, 1);
self.am.weapon.add_state("Idle",		"North",		undefined,	0, 1);
self.am.weapon.add_state("Idle",		"West",			undefined,	0, 1);

self.am.body.add_state("Walk",		"South",		spr_Human_Male_Walk,			0,		6, 7);
self.am.body.add_state("Walk",		"East",			spr_Human_Male_Walk,			6,		6, 7);
self.am.body.add_state("Walk",		"North",		spr_Human_Male_Walk,			12,		6, 7);
self.am.body.add_state("Walk",		"West",			spr_Human_Male_Walk,			18,		6, 7);
self.am.head.add_state("Walk",		"South",		spr_Human_Male_Walk,			24,		6, 7);
self.am.head.add_state("Walk",		"East",			spr_Human_Male_Walk,			30,		6, 7);
self.am.head.add_state("Walk",		"North",		spr_Human_Male_Walk,			36,		6, 7);
self.am.head.add_state("Walk",		"West",			spr_Human_Male_Walk,			42,		6, 7);
self.am.eyes.add_state("Walk",		"South",		spr_Human_Male_Walk,			48,		6, 7);
self.am.eyes.add_state("Walk",		"East",			spr_Human_Male_Walk,			54,		6, 7);
self.am.eyes.add_state("Walk",		"North",		spr_Human_Male_Walk,			60,		6, 7);
self.am.eyes.add_state("Walk",		"West",			spr_Human_Male_Walk,			66,		6, 7);
self.am.hair.add_state("Walk",		"South",		spr_Human_Male_Walk,			72,		6, 7);
self.am.hair.add_state("Walk",		"East",			spr_Human_Male_Walk,			78,		6, 7);
self.am.hair.add_state("Walk",		"North",		spr_Human_Male_Walk,			84,		6, 7);
self.am.hair.add_state("Walk",		"West",			spr_Human_Male_Walk,			90,		6, 7);

self.am.chest.add_state("Walk",		"South",		undefined,	0, 1, 7);
self.am.chest.add_state("Walk",		"East",			undefined,	0, 1, 7);
self.am.chest.add_state("Walk",		"North",		undefined,	0, 1, 7);
self.am.chest.add_state("Walk",		"West",			undefined,	0, 1, 7);

self.am.helmet.add_state("Walk",		"South",		undefined,	0, 1, 7);
self.am.helmet.add_state("Walk",		"East",			undefined,	0, 1, 7);
self.am.helmet.add_state("Walk",		"North",		undefined,	0, 1, 7);
self.am.helmet.add_state("Walk",		"West",			undefined,	0, 1, 7);

self.am.legs.add_state("Walk",		"South",		undefined,	0, 1, 7);
self.am.legs.add_state("Walk",		"East",			undefined,	0, 1, 7);
self.am.legs.add_state("Walk",		"North",		undefined,	0, 1, 7);
self.am.legs.add_state("Walk",		"West",			undefined,	0, 1, 7);

self.am.gloves.add_state("Walk",		"South",		undefined,	0, 1, 7);
self.am.gloves.add_state("Walk",		"East",			undefined,	0, 1, 7);
self.am.gloves.add_state("Walk",		"North",		undefined,	0, 1, 7);
self.am.gloves.add_state("Walk",		"West",			undefined,	0, 1, 7);

self.am.boots.add_state("Walk",		"South",		undefined,	0, 1, 7);
self.am.boots.add_state("Walk",		"East",			undefined,	0, 1, 7);
self.am.boots.add_state("Walk",		"North",		undefined,	0, 1, 7);
self.am.boots.add_state("Walk",		"West",			undefined,	0, 1, 7);

self.am.weapon.add_state("Walk",		"South",		undefined,	0, 1, 7);
self.am.weapon.add_state("Walk",		"East",			undefined,	0, 1, 7);
self.am.weapon.add_state("Walk",		"North",		undefined,	0, 1, 7);
self.am.weapon.add_state("Walk",		"West",			undefined,	0, 1, 7);


self.am.body.add_state("Attack",		"South",		spr_Human_Male_Attack,			0,		7, 7,,false);
self.am.body.add_state("Attack",		"East",			spr_Human_Male_Attack,			7,		7, 7,,false);
self.am.body.add_state("Attack",		"North",		spr_Human_Male_Attack,			14,		7, 7,,false);
self.am.body.add_state("Attack",		"West",			spr_Human_Male_Attack,			21,		7, 7,,false);
self.am.head.add_state("Attack",		"South",		spr_Human_Male_Attack,			28,		7, 7,,false);
self.am.head.add_state("Attack",		"East",			spr_Human_Male_Attack,			35,		7, 7,,false);
self.am.head.add_state("Attack",		"North",		spr_Human_Male_Attack,			42,		7, 7,,false);
self.am.head.add_state("Attack",		"West",			spr_Human_Male_Attack,			49,		7, 7,,false);
self.am.eyes.add_state("Attack",		"South",		spr_Human_Male_Attack,			56,		7, 7,,false);
self.am.eyes.add_state("Attack",		"East",			spr_Human_Male_Attack,			63,		7, 7,,false);
self.am.eyes.add_state("Attack",		"North",		spr_Human_Male_Attack,			70,		7, 7,,false);
self.am.eyes.add_state("Attack",		"West",			spr_Human_Male_Attack,			77,		7, 7,,false);
self.am.hair.add_state("Attack",		"South",		spr_Human_Male_Attack,			84,		7, 7,,false);
self.am.hair.add_state("Attack",		"East",			spr_Human_Male_Attack,			91,		7, 7,,false);
self.am.hair.add_state("Attack",		"North",		spr_Human_Male_Attack,			98,		7, 7,,false);
self.am.hair.add_state("Attack",		"West",			spr_Human_Male_Attack,			105,	7, 7,,false);

self.am.chest.add_state("Attack",		"South",		undefined,	0, 1, 7,,false);
self.am.chest.add_state("Attack",		"East",			undefined,	0, 1, 7,,false);
self.am.chest.add_state("Attack",		"North",		undefined,	0, 1, 7,,false);
self.am.chest.add_state("Attack",		"West",			undefined,	0, 1, 7,,false);

self.am.helmet.add_state("Attack",		"South",		undefined,	0, 1, 7,,false);
self.am.helmet.add_state("Attack",		"East",			undefined,	0, 1, 7,,false);
self.am.helmet.add_state("Attack",		"North",		undefined,	0, 1, 7,,false);
self.am.helmet.add_state("Attack",		"West",			undefined,	0, 1, 7,,false);

self.am.legs.add_state("Attack",		"South",		undefined,	0, 1, 7,,false);
self.am.legs.add_state("Attack",		"East",			undefined,	0, 1, 7,,false);
self.am.legs.add_state("Attack",		"North",		undefined,	0, 1, 7,,false);
self.am.legs.add_state("Attack",		"West",			undefined,	0, 1, 7,,false);

self.am.gloves.add_state("Attack",		"South",		undefined,	0, 1, 7,,false);
self.am.gloves.add_state("Attack",		"East",			undefined,	0, 1, 7,,false);
self.am.gloves.add_state("Attack",		"North",		undefined,	0, 1, 7,,false);
self.am.gloves.add_state("Attack",		"West",			undefined,	0, 1, 7,,false);

self.am.boots.add_state("Attack",		"South",		undefined,	0, 1, 7,,false);
self.am.boots.add_state("Attack",		"East",			undefined,	0, 1, 7,,false);
self.am.boots.add_state("Attack",		"North",		undefined,	0, 1, 7,,false);
self.am.boots.add_state("Attack",		"West",			undefined,	0, 1, 7,,false);

self.am.weapon.add_state("Attack",		"South",		undefined,	0, 1, 7,,false);
self.am.weapon.add_state("Attack",		"East",			undefined,	0, 1, 7,,false);
self.am.weapon.add_state("Attack",		"North",		undefined,	0, 1, 7,,false);
self.am.weapon.add_state("Attack",		"West",			undefined,	0, 1, 7,,false);



self.facing = "South";
self.update_facing = function(_state = self.fsm.get_current_state_name(), _override=false) {
	var _facing = self.facing;
	if (keyboard_check(ord("S")))	self.facing = "South";
	if (keyboard_check(ord("D")))	self.facing = "East";
	if (keyboard_check(ord("W")))	self.facing = "North";
	if (keyboard_check(ord("A")))	self.facing = "West";
	
	if (_facing != self.facing || _override)	{
		var _keys = variable_struct_get_names(self.am);
		for (var _i=0, _n=array_length(_keys); _i<_n; _i++) {
			var _key = _keys[_i];
			self.am[$ _key].set(_state, self.facing);
		}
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
		var _h = keyboard_check(ord("D"))-keyboard_check(ord("A"));
		var _v = keyboard_check(ord("S"))-keyboard_check(ord("W"));
		var _tilemap = layer_tilemap_get_id(layer_get_id("Collision"));
		
		if (place_meeting(self.x + self.spd*_h, self.y, _tilemap)) {
			while (!place_meeting(self.x + sign(_h), self.y, _tilemap)) {
				self.x += sign(_h);
			}
		}
		else {
			self.x += self.spd * _h;
		}
		if (place_meeting(self.x, self.y + self.spd * _v, _tilemap)) {
			while (!place_meeting(self.x, self.y + sign(_v), _tilemap)) {
				self.y += sign(_v);
			}
		}
		else {
			self.y += self.spd * _v;
		}
			
		  
		self.update_facing();
		
	},
	"leave": function() {
	},
});
self.fsm.add("Attack", {
	"enter": function() {
		self.update_facing(,true);
	},					   
	"step": function() {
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

self.fsm.add_transition(["Idle", "Walk"], "Attack", function() {
	//return device_mouse_check_button_pressed(0, mb_left);
	return keyboard_check_pressed(ord("E"));
});

self.fsm.add_transition("Attack", "Idle", function() {
	return self.am.body.has_ended();
});

self.fsm.init("Idle");

// Set all
var _keys = variable_struct_get_names(self.am);
for (var _i=0, _n=array_length(_keys); _i<_n; _i++) {
	var _key = _keys[_i];
	self.am[$ _key].set("Idle", self.facing);
}


