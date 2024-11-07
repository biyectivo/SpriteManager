var _i=0;
while (_i<4 && other.inventory[_i] != undefined) _i++;
if (_i<4) {
	variable_struct_set(self.data, "owner", other);
	other.inventory[_i] = self.data;
	instance_destroy();
}