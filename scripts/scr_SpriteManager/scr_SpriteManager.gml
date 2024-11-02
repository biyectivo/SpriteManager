
#macro	SPRITEMANAGER_VERSION		"2024.11"


function SpriteManager(_name="") constructor {
	self.name = _name;
	self.states = [];
	self.current_state_index = -1;
	self.counter = 0;
	self.current_frame = -1;
	self.max_counter = -1;
	
	self.last_sprite = -1;
	self.last_index = -1;
	
	self.__owner = other;
	self.__ts = undefined;
	
	/// @func add_state(_state, _direction, _sprite, _start_frame=0, _num_frames=sprite_get_number[_sprite], _delay=SPRITEMANAGER_DEFAULT_DELAY, _increment=1, _loops=true, _flip_horizontal=false, _callbacks=[])
	static add_state = function(_state, _direction, _sprite, _start_frame=0, _num_frames=sprite_get_number(_sprite), _delay=SPRITEMANAGER_DEFAULT_DELAY, _increment=1, _loops=true, _flip_horizontal=false, _callbacks=[]) {
		var _struct =	{	
							state: _state, 
							direction: _direction, 
							sprite: _sprite, 
							start_frame: _start_frame, 
							num_frames: _num_frames, 
							delay: _delay, 
							increment: _increment, 
							loops: _loops, 
							flip_horizontal: _flip_horizontal,
							started: false,
							ended: false,
							repeated_times: 0,
							cumulative_repeated_times: 0,
							callbacks: [],
						};
		array_push(self.states, _struct);
	}
	
	/// @func add_callback(_state, _direction, _moment, _callback, _repeats_every_loop=false)
	static add_callback = function(_state, _direction, _moment, _callback, _repeats_every_loop=false) {
		var _state_struct = get(_state, _direction);
		array_push(_state_struct.callbacks,
			{
				moment: _moment,
				callback: _callback,
				repeats_every_loop: _repeats_every_loop,
			}
		);
	}
	
	static set = function(_state, _direction, _start=true) {
		self.current_state_index = array_find_index(self.states, method({state: _state, direction: _direction}, function (_elem, _index) {
			return _elem.state = state && _elem.direction = direction;
		}));
		if (self.current_state_index == -1)	throw(string($"ERROR: State+direction combo {_state},{_direction} does not exist"));
		
		if (_start) start();
	}
	
	static get = function(_state, _direction) {
		var _idx = array_find_index(self.states, method({state: _state, direction: _direction}, function (_elem, _index) {
			return _elem.state = state && _elem.direction = direction;
		}));
		
		if (_idx == -1) throw(string($"ERROR: State+direction combo {_state},{_direction} does not exist"));
		return self.states[_idx];
	}
	
	static get_active_state = function() {
		if (self.current_state_index != -1)		return self.states[self.current_state_index];
		else return undefined;
	}
	
	static start = function() {
		if (self.current_state_index == -1)	throw("[SpriteManager] ERROR: No active state+direction set");
		
		var _state = self.states[self.current_state_index];
		self.counter = 0;
		self.current_frame = -1;
		self.last_sprite = -1;
		self.last_index = -1;
		self.max_counter = _state.num_frames;
		_state.started = true;
		_state.ended = false;
		_state.repeated_times = 0;
		if (time_source_exists(self.__ts)) time_source_destroy(self.__ts);
	}
	
	static step = function(_return_values = false) {
		if (self.current_state_index == -1)	throw("[SpriteManager] ERROR: No active state+direction set");
		
		var _state = self.states[self.current_state_index];
		if (_state.started && !_state.ended) {
			if ((!time_source_exists(self.__ts) || (time_source_exists(self.__ts) && time_source_get_state(self.__ts) == time_source_state_stopped))) {
				if (_state.loops || !_state.loops && self.counter < self.max_counter) {
					self.counter += 1;
					self.current_frame = (self.counter-1) % _state.num_frames;
					var _index = _state.start_frame + self.current_frame * _state.increment;
				
					if (SPRITEMANAGER_VERBOSE) show_debug_message($"[SpriteManager] INFO: SpriteManager '{self.name}' State: {_state.state}, Direction: {_state.direction}: Counter:{self.counter} Max Counter:{self.max_counter} Current Frame:{self.current_frame} Start Frame:{_state.start_frame} Image Index:{_index}");
					
					// Process callbacks
					for (var _i=0, _n=array_length(_state.callbacks); _i<_n; _i++) {
						var _callback = _state.callbacks[_i];
						if (_callback.repeats_every_loop) {
							if (self.current_frame+1 == _callback.moment) {
								_callback.callback();
							}
						}
						else {
							if (self.counter == _callback.moment) {
								_callback.callback();
							}
						}
					}
					
					if (time_source_exists(self.__ts)) time_source_destroy(self.__ts);
					self.__ts = time_source_create(SPRITEMANAGER_TIME_SOURCE_PARENT, _state.delay, time_source_units_frames, function() {}, [], 1, time_source_expire_after);
					time_source_start(self.__ts);
					
					self.last_sprite = _state.sprite;
					self.last_index = _index;
					
					if (!_return_values) {
						self.__owner.sprite_index = _state.sprite;
						self.__owner.image_index = _index;
						self.__owner.image_xscale = abs(self.__owner.image_xscale) * (_state.flip_horizontal ? -1 : 1);
					}
					
					if (_state.loops && self.counter > 0 && self.counter % self.max_counter == 1) {
						_state.repeated_times += 1;
						_state.cumulative_repeated_times += 1;
					}
					
				}				
				else {
					_state.ended = true;
				}
				
				if (_return_values) return {sprite_index: _state.sprite, image_index: _index, image_xscale: abs(self.__owner.image_xscale) * (_state.flip_horizontal ? -1 : 1), state_data: _state};				
			}
			else {
				if (_return_values)	return {sprite_index: self.last_sprite, image_index: self.last_index, image_xscale: abs(self.__owner.image_xscale) * (_state.flip_horizontal ? -1 : 1),  state: _state};
			}
		}
		else {
			if (_return_values)	return {sprite_index: self.last_sprite, image_index: self.last_index, image_xscale: abs(self.__owner.image_xscale) * (_state.flip_horizontal ? -1 : 1), state: _state};
		}
	}
	
	static pause = function() {
		if (is_running())	time_source_pause(self.__ts);
	}
	
	static resume = function() {
		if (is_paused())	time_source_resume(self.__ts);
	}
	
	static toggle_pause = function() {
		if (is_running())		pause();
		else if (is_paused())	resume();
	}
	
	static stop = function() {
		if (self.current_state_index == -1)	throw("[SpriteManager] ERROR: No active state+direction set");
		
		var _state = self.states[self.current_state_index];
		if (time_source_exists(self.__ts))	{
			time_source_stop(self.__ts);
			_state.ended = true;
		}
	}
	
	static has_started = function() {
		if (self.current_state_index == -1)	throw("[SpriteManager] ERROR: No active state+direction set");
		else return self.states[self.current_state_index].started;
	}
	
	static has_ended = function() {
		if (self.current_state_index == -1)	throw("[SpriteManager] ERROR: No active state+direction set");
		else return self.states[self.current_state_index].ended;
	}
	
	static is_running = function() {
		if (self.current_state_index == -1)	throw("[SpriteManager] ERROR: No active state+direction set");
		else return time_source_exists(self.__ts) && time_source_get_state(self.__ts) == time_source_state_active;
	}
	
	static is_paused = function() {
		if (self.current_state_index == -1)	throw("[SpriteManager] ERROR: No active state+direction set");
		else return time_source_exists(self.__ts) && time_source_get_state(self.__ts) == time_source_state_paused;
	}
	
	static cleanup = function() {
		if (time_source_exists(self.__ts)) time_source_destroy(self.__ts);
	}
}

show_debug_message($"Welcome to SpriteManager {SPRITEMANAGER_VERSION} by manta ray");