if (self.fsm.get_current_state_name() == "Hurt") self.image_blend = c_red;
else self.image_blend = c_white;

draw_self();
//draw_text(self.x, self.y-128, self.fsm.get_current_state_name());