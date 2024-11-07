self.db = {
	"Cotton_Shirt": {
		"name": "Cotton Shirt",
		"image_index": 18,
		"callback": function() {
			worn = !worn;
			if (worn) {
				wear(owner, "chest", "spr_Clothes_Armor", [16,20,24,28], 4, [24,30,36,42], 6);
			}
			else {
				unwear(owner, "chest");
			}
		},
	},
	"Leather_Cuirass": {
		"name": "Leather Cuirass",
		"image_index": 23,
		"callback": function() {
			worn = !worn;
			if (worn) {
				wear(owner, "chest", "spr_Clothes_Armor", [32,36,40,44], 4, [48,54,60,66], 6);
			}
			else {
				unwear(owner, "chest");
			}
		},
	},
	"Leather_Boots": {
		"name": "Leather Boots",
		"image_index": 24,
		"callback": function() {
			worn = !worn;
			if (worn) {
				wear(owner, "boots", "spr_Clothes_Armor", [96,100,104,108], 4, [144,150,156,162], 6);
			}
			else {
				unwear(owner, "boots");
			}	
		},
	},
	"Leather_Gloves": {
		"name": "Leather Gloves",
		"image_index": 22,
		"callback": function() {
			worn = !worn;
			if (worn) {
				wear(owner, "gloves", "spr_Clothes_Armor", [80,84,88,92], 4, [120,126,132,138], 6);
			}
			else {
				unwear(owner, "gloves");
			}		
		},
	},
	"Leather_Pants": {
		"name": "Leather Pants",
		"image_index": 20,
		"callback": function() {
			worn = !worn;
			if (worn) {
				wear(owner, "legs", "spr_Clothes_Armor", [48,52,56,60], 4, [72,78,84,90], 6);
			}
			else {
				unwear(owner, "legs");
			}	
		},
	},
	"Cotton_Pants": {
		"name": "Cotton Pants",
		"image_index": 19,
		"callback": function() {
			worn = !worn;
			if (worn) {
				wear(owner, "legs", "spr_Clothes_Armor", [0,4,8,12], 4, [0,6,12,18], 6);
			}
			else {
				unwear(owner, "legs");
			}
		},
	},
	"Leather_Helmet": {
		"name": "Leather Helmet",
		"image_index": 21,
		"callback": function() {
			worn = !worn;
			if (worn) {
				wear(owner, "helmet", "spr_Clothes_Armor", [64,68,72,76], 4, [96,102,108,114], 6);
			}
			else {
				unwear(owner, "helmet");
			}
		},
	},
};
self.data = self.db[$ self.key];

variable_struct_set(self.data, "worn", false);

self.image_index = self.data.image_index;

