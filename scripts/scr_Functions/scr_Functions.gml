function is_wearing(_owner, _type, _state="Idle", _dir="South") {
	return _owner.am[$ _type].get(_state, _dir).sprite != undefined;
}

function mark_unworn_items(_owner, _type) {
	var _keys = variable_struct_get_names(Game.db);
	for (var _i=0, _n=array_length(_keys); _i<_n; _i++) {
		var _key = _keys[_i];
		if (Game.db[$ _key].worn && Game.db[$ _key].type == _type)		Game.db[$ _key].worn = false;
	}
}

function mark_unworn(_owner, _item) {
	var _keys = variable_struct_get_names(Game.db);
	for (var _i=0, _n=array_length(_keys); _i<_n; _i++) {
		var _key = _keys[_i];
		if (Game.db[$ _key].worn && Game.db[$ _key].key == _item)		Game.db[$ _key].worn = false;
	}
}

function wear(_owner, _type, _sprite_base, _frames_senw_idle, _num_frames_idle, _frames_senw_walk, _num_frames_walk, _frames_senw_attack, _num_frames_attack){
	var _sprite = asset_get_index(_sprite_base+"_Idle")
	_owner.am[$ _type].get("Idle", "South").sprite =  _sprite;
	_owner.am[$ _type].get("Idle", "East").sprite =   _sprite;
	_owner.am[$ _type].get("Idle", "North").sprite =  _sprite;
	_owner.am[$ _type].get("Idle", "West").sprite =   _sprite;
	_owner.am[$ _type].get("Idle", "South").start_frame =  _frames_senw_idle[0];
	_owner.am[$ _type].get("Idle", "East").start_frame =   _frames_senw_idle[1];
	_owner.am[$ _type].get("Idle", "North").start_frame =  _frames_senw_idle[2];
	_owner.am[$ _type].get("Idle", "West").start_frame =   _frames_senw_idle[3];
	_owner.am[$ _type].get("Idle", "South").__.original_start_frame =  _frames_senw_idle[0];
	_owner.am[$ _type].get("Idle", "East").__.original_start_frame =   _frames_senw_idle[1];
	_owner.am[$ _type].get("Idle", "North").__.original_start_frame =  _frames_senw_idle[2];
	_owner.am[$ _type].get("Idle", "West").__.original_start_frame =   _frames_senw_idle[3];
	_owner.am[$ _type].get("Idle", "South").num_frames =  _num_frames_idle;
	_owner.am[$ _type].get("Idle", "East").num_frames =   _num_frames_idle;
	_owner.am[$ _type].get("Idle", "North").num_frames =  _num_frames_idle;
	_owner.am[$ _type].get("Idle", "West").num_frames =   _num_frames_idle;
	
	var _sprite = asset_get_index(_sprite_base+"_Walk")
	_owner.am[$ _type].get("Walk", "South").sprite =  _sprite;
	_owner.am[$ _type].get("Walk", "East").sprite =   _sprite;
	_owner.am[$ _type].get("Walk", "North").sprite =  _sprite;
	_owner.am[$ _type].get("Walk", "West").sprite =   _sprite;
	_owner.am[$ _type].get("Walk", "South").start_frame =  _frames_senw_walk[0];
	_owner.am[$ _type].get("Walk", "East").start_frame =   _frames_senw_walk[1];
	_owner.am[$ _type].get("Walk", "North").start_frame =  _frames_senw_walk[2];
	_owner.am[$ _type].get("Walk", "West").start_frame =   _frames_senw_walk[3];
	_owner.am[$ _type].get("Walk", "South").__.original_start_frame =  _frames_senw_walk[0];
	_owner.am[$ _type].get("Walk", "East").__.original_start_frame =   _frames_senw_walk[1];
	_owner.am[$ _type].get("Walk", "North").__.original_start_frame =  _frames_senw_walk[2];
	_owner.am[$ _type].get("Walk", "West").__.original_start_frame =   _frames_senw_walk[3];
	_owner.am[$ _type].get("Walk", "South").num_frames =  _num_frames_walk;
	_owner.am[$ _type].get("Walk", "East").num_frames =   _num_frames_walk;
	_owner.am[$ _type].get("Walk", "North").num_frames =  _num_frames_walk;
	_owner.am[$ _type].get("Walk", "West").num_frames =   _num_frames_walk;
	
	var _sprite = asset_get_index(_sprite_base+"_Attack")
	_owner.am[$ _type].get("Attack", "South").sprite =  _sprite;
	_owner.am[$ _type].get("Attack", "East").sprite =   _sprite;
	_owner.am[$ _type].get("Attack", "North").sprite =  _sprite;
	_owner.am[$ _type].get("Attack", "West").sprite =   _sprite;
	_owner.am[$ _type].get("Attack", "South").start_frame =  _frames_senw_attack[0];
	_owner.am[$ _type].get("Attack", "East").start_frame =   _frames_senw_attack[1];
	_owner.am[$ _type].get("Attack", "North").start_frame =  _frames_senw_attack[2];
	_owner.am[$ _type].get("Attack", "West").start_frame =   _frames_senw_attack[3];
	_owner.am[$ _type].get("Attack", "South").__.original_start_frame =  _frames_senw_attack[0];
	_owner.am[$ _type].get("Attack", "East").__.original_start_frame =   _frames_senw_attack[1];
	_owner.am[$ _type].get("Attack", "North").__.original_start_frame =  _frames_senw_attack[2];
	_owner.am[$ _type].get("Attack", "West").__.original_start_frame =   _frames_senw_attack[3];
	_owner.am[$ _type].get("Attack", "South").num_frames =  _num_frames_attack;
	_owner.am[$ _type].get("Attack", "East").num_frames =   _num_frames_attack;
	_owner.am[$ _type].get("Attack", "North").num_frames =  _num_frames_attack;
	_owner.am[$ _type].get("Attack", "West").num_frames =   _num_frames_attack;
	
	var _keys = variable_struct_get_names(_owner.am);
	for (var _i=0, _n=array_length(_keys); _i<_n; _i++) {
		var _key = _keys[_i];
		_owner.am[$ _key].reset();
	}
}

function unwear(_owner, _type) {
	_owner.am[$ _type].get("Idle", "South").sprite =  undefined;
	_owner.am[$ _type].get("Idle", "East").sprite =   undefined;
	_owner.am[$ _type].get("Idle", "North").sprite =  undefined;
	_owner.am[$ _type].get("Idle", "West").sprite =   undefined;
	_owner.am[$ _type].get("Idle", "South").start_frame =  0;
	_owner.am[$ _type].get("Idle", "East").start_frame =   0;
	_owner.am[$ _type].get("Idle", "North").start_frame =  0;
	_owner.am[$ _type].get("Idle", "West").start_frame =   0;
	_owner.am[$ _type].get("Idle", "South").__.original_start_frame =  0;
	_owner.am[$ _type].get("Idle", "East").__.original_start_frame =   0;
	_owner.am[$ _type].get("Idle", "North").__.original_start_frame =  0;
	_owner.am[$ _type].get("Idle", "West").__.original_start_frame =   0;
	_owner.am[$ _type].get("Idle", "South").num_frames =  1;
	_owner.am[$ _type].get("Idle", "East").num_frames =   1;
	_owner.am[$ _type].get("Idle", "North").num_frames =  1;
	_owner.am[$ _type].get("Idle", "West").num_frames =   1;
	
	_owner.am[$ _type].get("Walk", "South").sprite = undefined;
	_owner.am[$ _type].get("Walk", "East").sprite =  undefined;
	_owner.am[$ _type].get("Walk", "North").sprite = undefined;
	_owner.am[$ _type].get("Walk", "West").sprite =  undefined;
	_owner.am[$ _type].get("Walk", "South").start_frame =  0;
	_owner.am[$ _type].get("Walk", "East").start_frame =   0;
	_owner.am[$ _type].get("Walk", "North").start_frame =  0;
	_owner.am[$ _type].get("Walk", "West").start_frame =   0;
	_owner.am[$ _type].get("Walk", "South").__.original_start_frame =  0;
	_owner.am[$ _type].get("Walk", "East").__.original_start_frame =   0;
	_owner.am[$ _type].get("Walk", "North").__.original_start_frame =  0;
	_owner.am[$ _type].get("Walk", "West").__.original_start_frame =   0;
	_owner.am[$ _type].get("Walk", "South").num_frames =  1;
	_owner.am[$ _type].get("Walk", "East").num_frames =   1;
	_owner.am[$ _type].get("Walk", "North").num_frames =  1;
	_owner.am[$ _type].get("Walk", "West").num_frames =   1;
	
	_owner.am[$ _type].get("Attack", "South").sprite = undefined;
	_owner.am[$ _type].get("Attack", "East").sprite =  undefined;
	_owner.am[$ _type].get("Attack", "North").sprite = undefined;
	_owner.am[$ _type].get("Attack", "West").sprite =  undefined;
	_owner.am[$ _type].get("Attack", "South").start_frame =  0;
	_owner.am[$ _type].get("Attack", "East").start_frame =   0;
	_owner.am[$ _type].get("Attack", "North").start_frame =  0;
	_owner.am[$ _type].get("Attack", "West").start_frame =   0;
	_owner.am[$ _type].get("Attack", "South").__.original_start_frame =  0;
	_owner.am[$ _type].get("Attack", "East").__.original_start_frame =   0;
	_owner.am[$ _type].get("Attack", "North").__.original_start_frame =  0;
	_owner.am[$ _type].get("Attack", "West").__.original_start_frame =   0;
	_owner.am[$ _type].get("Attack", "South").num_frames =  1;
	_owner.am[$ _type].get("Attack", "East").num_frames =   1;
	_owner.am[$ _type].get("Attack", "North").num_frames =  1;
	_owner.am[$ _type].get("Attack", "West").num_frames =   1;
	
	var _keys = variable_struct_get_names(_owner.am);
	for (var _i=0, _n=array_length(_keys); _i<_n; _i++) {
		var _key = _keys[_i];
		_owner.am[$ _key].reset();
	}
}