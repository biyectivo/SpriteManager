self.fsm.step();
self.fsm.transition()

// animation manager step
var _keys = variable_struct_get_names(self.am);
for (var _i=0, _n=array_length(_keys); _i<_n; _i++) {
	var _key = _keys[_i];
	self.animation_data[$ _key] = self.am[$ _key].step(true);
}