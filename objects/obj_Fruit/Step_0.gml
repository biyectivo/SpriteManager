self.image_angle += 4 * self.sgn;
self.x += lengthdir_x(self.spd, self.direction);
self.y += lengthdir_y(self.spd, self.direction);

part_system_position(Game.ps, self.x, self.y);