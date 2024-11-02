#region Sprite Manager

	self.am = new SpriteManager();
	self.am.add_state("Idle", "Right", spr_Idle,,,6);
	self.am.add_state("Idle", "Left", spr_Idle,,,6,,, true);
	self.am.add_state("Walk", "Right", spr_Walk,,,6);
	self.am.add_state("Walk", "Left", spr_Walk,,,6,,, true);
	self.am.add_state("Run", "Right", spr_Run,,,4);
	self.am.add_state("Run", "Left", spr_Run,,,4,,, true);
	self.am.add_state("Jump", "Right", spr_Jump,,,4,,false);
	self.am.add_state("Jump", "Left", spr_Jump,,,4,,false, true);
	self.am.add_state("Attack_1", "Right", spr_Attack_1,,,4,, false);
	self.am.add_state("Attack_1", "Left", spr_Attack_1,,,4,,false,true);
	self.am.add_state("Attack_2", "Right", spr_Attack_2,,,4,, false);
	self.am.add_state("Attack_2", "Left", spr_Attack_2,,,4,,false,true);
	self.am.add_state("Attack_3", "Right", spr_Attack_3,,,4,, false);
	self.am.add_state("Attack_3", "Left", spr_Attack_3,,,4,,false,true);
	self.am.add_state("Hurt", "Right", spr_Hurt,,,4,, false);
	self.am.add_state("Hurt", "Left", spr_Hurt,,,4,,false,true);
	
	self.am.add_state("Die", "Right", spr_Dead,,,4,, false);
	self.am.add_state("Die", "Left", spr_Dead,,,4,,false,true);
	
	self.am.add_callback("Run", "Right", 4, function() {
		show_debug_message($"{self.am.counter} {self.am.current_frame} {self.am.get_active_state()}");
	});
	
#endregion


#region State Machine
	
	#region Stats
		
		self.hp = 3;
		
		self.walk_spd = 4;
		self.run_spd = 8;
		self.walk_jump_accel = -12;
		self.run_jump_accel = -16;
		self.grav_accel = 0.45;
		self.vertical_spd = 0;
		

		self.facing = "Right";
		
	#endregion
	
	#region Helper Methods
		
		self.grounded = function() {
			return place_meeting(self.x, self.y+1, obj_Wall);
		}
		
		self.move_horizontal = function(_spd) {
			var _h = keyboard_check(ord("D")) - keyboard_check(ord("A"));
			if (_h != 0) {
				var _dx = _spd * _h;
				if (place_meeting(self.x + _dx, self.y, obj_Wall)) {
					while (!place_meeting(self.x + sign(_dx), self.y, obj_Wall))	self.x += sign(_dx);
				}
				else {
					self.x += _dx;
				}
			}
		}
		
		self.apply_gravity = function() {
			self.vertical_spd += self.grav_accel;
			if (self.grounded()) {
				self.vertical_spd = 0;
				if (keyboard_check_pressed(ord("W")))	self.vertical_spd += (keyboard_check(vk_shift) ? self.run_jump_accel : self.walk_jump_accel);
			}
			
			if (place_meeting(self.x, self.y + self.vertical_spd, obj_Wall)) {
				while (!place_meeting(self.x, self.y + sign(self.vertical_spd), obj_Wall))		self.y += sign(self.vertical_spd);
			}
			else {
				self.y += self.vertical_spd;
			}
		}
		
		self.update_facing = function() {
			var _facing = self.facing;
			if (keyboard_check(ord("A")))	self.facing = "Left";
			if (keyboard_check(ord("D")))	self.facing = "Right";
			return (self.facing != _facing);
		}
	
	#endregion
	
	#region States
	
		self.fsm = new StateMachine();

		self.fsm.add("Idle", {
			"enter": function() {
				self.am.set("Idle", self.facing);
			},
			"step": function() {
				self.apply_gravity();
			},
			"leave": function() {
			},
		});

		self.fsm.add("Walk", {
			"enter": function() {
				self.am.set("Walk", self.facing);
			},
			"step": function() {
				self.apply_gravity();
				self.move_horizontal(self.walk_spd);
				if (self.update_facing())	self.am.set("Walk", self.facing);
			},
			"leave": function() {
			},
		});

		self.fsm.add("Run", {
			"enter": function() {
				self.am.set("Run", self.facing);
			},
			"step": function() {
				self.apply_gravity();
				self.move_horizontal(self.run_spd);
				if (self.update_facing())	self.am.set("Run", self.facing);
			},
			"leave": function() {
			},
		});
		
		self.fsm.add("Jump", {
			"enter": function() {
				self.am.set("Jump", self.facing);
			},
			"step": function() {
				self.apply_gravity();
				self.move_horizontal(keyboard_check(vk_shift) ? self.run_spd : self.walk_spd);
				if (self.update_facing())	self.am.set("Jump", self.facing);
			},
			"leave": function() {
			},
		});

		self.fsm.add("Attack_1", {
			"enter": function() {
				self.am.set("Attack_1", self.facing);
			},
			"step": function() {
				self.move_horizontal(keyboard_check(vk_shift) ? self.run_spd : self.walk_spd);
				self.apply_gravity();
			},
			"leave": function() {
			},
		});
		
		self.fsm.add("Attack_2", {
			"enter": function() {
				self.am.set("Attack_2", self.facing);
			},
			"step": function() {
				self.move_horizontal(keyboard_check(vk_shift) ? self.run_spd : self.walk_spd);
				self.apply_gravity();
			},
			"leave": function() {
			},
		});
		
		self.fsm.add("Attack_3", {
			"enter": function() {
				self.am.set("Attack_3", self.facing);
			},
			"step": function() {
				self.move_horizontal(keyboard_check(vk_shift) ? self.run_spd : self.walk_spd);
				self.apply_gravity();
			},
			"leave": function() {
			},
		});
		
		self.fsm.add("Hurt", {
			"enter": function() {
				self.am.set("Hurt", self.facing);
			},
			"step": function() {
			},
			"leave": function() {
			},
		});
		
		self.fsm.add("Die", {
			"enter": function() {
				self.am.set("Die", self.facing);
			},
			"step": function() {
			},
			"leave": function() {
			},
		});
		
	#endregion
	
	#region Transitions
		
		self.fsm.add_transition("Idle", "Walk", function() {
			return !keyboard_check(vk_shift) && (keyboard_check(ord("D")) || keyboard_check(ord("A")));
		});
		
		self.fsm.add_transition(["Idle", "Walk"], "Run", function() {
			return keyboard_check(vk_shift) && (keyboard_check(ord("D")) || keyboard_check(ord("A")));
		});
		
		self.fsm.add_transition(["Walk", "Run"], "Idle", function() {
			return !(keyboard_check(ord("D")) || keyboard_check(ord("A")));
		});
		
		self.fsm.add_transition(["Idle", "Walk", "Run", "Jump"], "Attack_1", function() {
			return device_mouse_check_button_pressed(0, mb_left);
		});
		
		self.fsm.add_transition("Run", "Walk", function() {
			return !keyboard_check(vk_shift);
		});
		
		self.fsm.add_transition("Walk", "Run", function() {
			return keyboard_check(vk_shift);
		});
		
		self.fsm.add_transition(["Idle", "Walk", "Run"], "Jump", function() {
			return keyboard_check_pressed(ord("W"));
		});
		
		self.fsm.add_transition("Jump", "Idle", function() {
			return self.grounded();
		});
		
		self.fsm.add_transition("Attack_1", "Idle", function() {
			return self.am.has_ended();
		});
		
		self.fsm.add_transition(["Idle", "Walk", "Run", "Jump"], "Attack_2", function() {
			return device_mouse_check_button_pressed(0, mb_right);
		});
		
		self.fsm.add_transition("Attack_2", "Idle", function() {
			return self.am.has_ended();
		});
		
		self.fsm.add_transition(["Idle", "Walk", "Run", "Jump"], "Attack_3", function() {
			return device_mouse_check_button_pressed(0, mb_middle);
		});
		
		self.fsm.add_transition("Attack_3", "Idle", function() {
			return self.am.has_ended();
		});
		
		self.fsm.add_transition("Hurt", "Idle", function() {
			return self.am.has_ended();
		});
		
		self.fsm.add_transition([], "Die", function() {
			return self.hp <= 0;
		});
		
	#endregion
	
	self.fsm.init("Idle");
	
#endregion
