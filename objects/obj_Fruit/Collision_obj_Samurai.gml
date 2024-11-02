if (other.fsm.get_current_state_name() != "Die") {
	part_emitter_region(Game.ps, self.emitter, -32, 32, -32, 32, ps_shape_ellipse, ps_distr_gaussian);
	part_emitter_burst(Game.ps, self.emitter, self.particle_type , 500);

	if (other.fsm.get_current_state_name() == "Attack_1" || other.fsm.get_current_state_name() == "Attack_2" || other.fsm.get_current_state_name() == "Attack_3") {
		instance_destroy();
	}
	else {
		other.fsm.trigger("Hurt");
		other.hp--;
		instance_destroy();
	}
}