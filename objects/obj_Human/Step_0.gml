self.fsm.step();
self.fsm.transition()

self.animation_data.body = self.am.body.step(true);
self.animation_data.head = self.am.head.step(true);
self.animation_data.eyes = self.am.eyes.step(true);
self.animation_data.hair = self.am.hair.step(true);