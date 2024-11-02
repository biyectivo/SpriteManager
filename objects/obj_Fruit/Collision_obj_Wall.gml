part_emitter_region(Game.ps, self.emitter, -32, 32, -32, 32, ps_shape_ellipse, ps_distr_gaussian);
part_emitter_burst(Game.ps, self.emitter, self.particle_type , 500);
instance_destroy();