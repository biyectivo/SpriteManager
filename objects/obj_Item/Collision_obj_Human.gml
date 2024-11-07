var _n = array_length(obj_Human.inventory);
var _i=0;
while (_i<_n && other.inventory[_i] != undefined) _i++;
if (_i<_n) {
	variable_struct_set(self.data, "owner", other);
	other.inventory[_i] = self.data;
	instance_destroy();
}