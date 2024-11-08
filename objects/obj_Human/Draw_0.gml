draw_sprite_ext(self.animation_data.body.sprite_index, self.animation_data.body.image_idx, self.x, self.y, self.animation_data.body.image_xscale, self.image_yscale, self.image_angle, self.image_blend, self.image_alpha);
draw_sprite_ext(self.animation_data.head.sprite_index, self.animation_data.head.image_idx, self.x, self.y, self.animation_data.head.image_xscale, self.image_yscale, self.image_angle, self.image_blend, self.image_alpha);
draw_sprite_ext(self.animation_data.eyes.sprite_index, self.animation_data.eyes.image_idx, self.x, self.y, self.animation_data.eyes.image_xscale, self.image_yscale, self.image_angle, self.image_blend, self.image_alpha);
draw_sprite_ext(self.animation_data.hair.sprite_index, self.animation_data.hair.image_idx, self.x, self.y, self.animation_data.hair.image_xscale, self.image_yscale, self.image_angle, self.image_blend, self.image_alpha);

var _offset = 0;

if (self.animation_data.chest.sprite_index != undefined)		{
	draw_sprite_ext(self.animation_data.chest.sprite_index, self.animation_data.chest.image_idx, self.x, self.y+_offset, self.animation_data.chest.image_xscale, self.image_yscale, self.image_angle, self.image_blend, self.image_alpha);
}
if (self.animation_data.helmet.sprite_index != undefined)		{
	draw_sprite_ext(self.animation_data.helmet.sprite_index, self.animation_data.helmet.image_idx, self.x, self.y+_offset, self.animation_data.helmet.image_xscale, self.image_yscale, self.image_angle, self.image_blend, self.image_alpha);
}
if (self.animation_data.legs.sprite_index != undefined)		{
	draw_sprite_ext(self.animation_data.legs.sprite_index, self.animation_data.legs.image_idx, self.x, self.y+_offset, self.animation_data.legs.image_xscale, self.image_yscale, self.image_angle, self.image_blend, self.image_alpha);
}
if (self.animation_data.gloves.sprite_index != undefined)		{
	draw_sprite_ext(self.animation_data.gloves.sprite_index, self.animation_data.gloves.image_idx, self.x, self.y+_offset, self.animation_data.gloves.image_xscale, self.image_yscale, self.image_angle, self.image_blend, self.image_alpha);
}
if (self.animation_data.boots.sprite_index != undefined)		{
	draw_sprite_ext(self.animation_data.boots.sprite_index, self.animation_data.boots.image_idx, self.x, self.y+_offset, self.animation_data.boots.image_xscale, self.image_yscale, self.image_angle, self.image_blend, self.image_alpha);
}

// weapon

if (self.animation_data.weapon.sprite_index != undefined)		{
	draw_sprite_ext(self.animation_data.weapon.sprite_index, self.animation_data.weapon.image_idx, self.x, self.y+_offset, self.animation_data.weapon.image_xscale, self.image_yscale, self.image_angle, self.image_blend, self.image_alpha);
}
