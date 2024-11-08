randomize();
window_set_size(960*2, 540*2);
window_center();

self.ts = -1;

self.ps = part_system_create();

self.timer = 0;



self.db = {
	"Cotton_Shirt": {
		"key": "Cotton_Shirt",
		"name": "Cotton Shirt",
		"type": "chest",
		"image_idx": 18,
		"callback": function() {
			worn = !worn;
			if (worn) {
				mark_unworn_items(owner, type);
				worn = true;
				if (is_wearing(owner, "chest"))	unwear(owner, "chest");
				wear(owner, "chest", "spr_Clothes_Armor", [16,20,24,28], 4, [24,30,36,42], 6, [28,35,42,49], 7);
			}
			else {
				unwear(owner, "chest");
			}
		},
	},
	"Leather_Cuirass": {
		"name": "Leather Cuirass",
		"key": "Leather_Cuirass",
		"type": "chest",
		"image_idx": 23,
		"callback": function() {
			worn = !worn;
			if (worn) {
				mark_unworn_items(owner, type);
				worn = true;
				if (is_wearing(owner, "chest"))	unwear(owner, "chest");
				wear(owner, "chest", "spr_Clothes_Armor", [32,36,40,44], 4, [48,54,60,66], 6, [56,63,70,77], 7);
			}
			else {
				unwear(owner, "chest");
			}
		},
	},
	"Leather_Boots": {
		"name": "Leather Boots",
		"key": "Leather_Boots",
		"type": "boots",
		"image_idx": 24,
		"callback": function() {
			worn = !worn;
			if (worn) {
				mark_unworn_items(owner, type);
				worn = true;
				if (is_wearing(owner, "boots"))	unwear(owner, "boots");
				wear(owner, "boots", "spr_Clothes_Armor", [96,100,104,108], 4, [144,150,156,162], 6, [168,175,182,189], 7);
			}
			else {
				unwear(owner, "boots");
			}	
		},
	},
	"Leather_Gloves": {
		"name": "Leather Gloves",
		"key": "Leather_Gloves",
		"type": "gloves",
		"image_idx": 22,
		"callback": function() {
			worn = !worn;
			if (worn) {
				mark_unworn_items(owner, type);
				worn = true;
				if (is_wearing(owner, "gloves"))	unwear(owner, "gloves");
				wear(owner, "gloves", "spr_Clothes_Armor", [80,84,88,92], 4, [120,126,132,138], 6, [140,147,154,161], 7);
			}
			else {
				unwear(owner, "gloves");
			}		
		},
	},
	"Leather_Pants": {
		"name": "Leather Pants",
		"key": "Leather_Pants",
		"type": "legs",
		"image_idx": 20,
		"callback": function() {
			worn = !worn;
			if (worn) {
				mark_unworn_items(owner, type);
				worn = true;
				if (is_wearing(owner, "legs"))	unwear(owner, "legs");
				wear(owner, "legs", "spr_Clothes_Armor", [48,52,56,60], 4, [72,78,84,90], 6, [84,91,98,105], 7);
			}
			else {
				unwear(owner, "legs");
			}	
		},
	},
	"Cotton_Pants": {
		"name": "Cotton Pants",
		"key": "Cotton_Pants",
		"type": "legs",
		"image_idx": 19,
		"callback": function() {
			worn = !worn;
			if (worn) {
				mark_unworn_items(owner, type);
				worn = true;
				if (is_wearing(owner, "legs"))	unwear(owner, "legs");
				wear(owner, "legs", "spr_Clothes_Armor", [0,4,8,12], 4, [0,6,12,18], 6, [0,7,14,21], 7);
			}
			else {
				unwear(owner, "legs");
			}
		},
	},
	"Leather_Helmet": {
		"name": "Leather Helmet",
		"key": "Leather_Helmet",
		"type": "helmet",
		"image_idx": 21,
		"callback": function() {
			worn = !worn;
			if (worn) {
				mark_unworn_items(owner, type);
				worn = true;
				if (is_wearing(owner, "helmet"))	unwear(owner, "helmet");
				wear(owner, "helmet", "spr_Clothes_Armor", [64,68,72,76], 4, [96,102,108,114], 6, [112,119,126,133], 7);
			}
			else {
				unwear(owner, "helmet");
			}
		},
	},
	"Sword": {
		"name": "One-Handed Sword",
		"key": "Sword",
		"type": "weapon",
		"image_idx": 12,
		"callback": function() {
			worn = !worn;
			if (worn) {
				mark_unworn_items(owner, type);
				worn = true;
				if (is_wearing(owner, "weapon"))	unwear(owner, "weapon");
				wear(owner, "weapon", "spr_Weapons", [0,4,8,12], 4, [0,6,12,18], 6, [0,7,14,21], 7);
			}
			else {
				unwear(owner, "weapon");
			}
		},
	},
	"Axe": {
		"name": "One-Handed Axe",
		"key": "Axe",
		"type": "weapon",
		"image_idx": 13,
		"callback": function() {
			worn = !worn;
			if (worn) {
				mark_unworn_items(owner, type);
				worn = true;
				if (is_wearing(owner, "weapon"))	unwear(owner, "weapon");
				wear(owner, "weapon", "spr_Weapons", [16,20,24,28], 4, [24,30,36,42], 6, [28,35,42,49], 7);
			}
			else {
				unwear(owner, "weapon");
			}
		},
	},
};