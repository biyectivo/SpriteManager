self.color = choose("Red", "Green", "Yellow");
var _color = self.color == "Red" ? c_red : (self.color == "Green" ? c_green : c_yellow);

self.sprite_index = asset_get_index("spr_Fruit_"+self.color);
self.sgn = choose(1, -1);
self.spd = 4 + Game.timer/10000;
self.scale = 0.4;
self.image_xscale = self.scale;
self.image_yscale = self.scale;
//ParticleSystem1

part_system_draw_order(Game.ps, true);

//Emitter
self.particle_type = part_type_create();
part_type_shape(self.particle_type , pt_shape_star);
part_type_size(self.particle_type , 0.11, 0.14, 0, 0);
part_type_scale(self.particle_type , 1, 1);
part_type_speed(self.particle_type , 5, 15, 0, 0);
part_type_direction(self.particle_type , 45, 135, 0, 0);
part_type_gravity(self.particle_type , 1, 270);
part_type_orientation(self.particle_type , 5, 350, 0, 0, false);
if (self.color == "Red") {
	part_type_colour3(self.particle_type , $0000D3, $1919FF, $4C4CFF);
}
else if (self.color == "Green") {
	part_type_colour3(self.particle_type , c_lime, #66ff66, #aaffaa);
}
else {
	part_type_colour3(self.particle_type , #cccc00, c_yellow, #eeee00);
}

part_type_alpha3(self.particle_type , 1, 0.5, 0);
part_type_blend(self.particle_type , true);
part_type_life(self.particle_type , 80, 80);

self.emitter = part_emitter_create(Game.ps);