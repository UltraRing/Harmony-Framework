/// @description Values
	//Randomize the animal
	random_animal = random(array_length(obj_level.animal));
	
	//Animal values for different types
	animal_type = obj_level.animal[random_animal];
	grav_arr = [0.09375, 0.21875, 0.09375, 0.21875, 0.21875, 0.21875, 0.21875];
	jump_force = [4, 4, 3, 3.5, 3, 1.5, 3]
	accel = [3, 2, 2, 2.5, 1.5, 1.25, 1.75];
	
	// Create the animator
	animator = new animator_create();

	// Add the animal animations
	animation_add(ANIMAL.FLICKY, spr_animal_flicky, 0, 1);
	animation_add(ANIMAL.POCKY, spr_animal_pocky, 0, 1);
	animation_add(ANIMAL.CUCKY, spr_animal_cucky, 0, 1);
	animation_add(ANIMAL.RICKY, spr_animal_ricky, 0, 1);
	animation_add(ANIMAL.PECKY, spr_animal_pecky, 0, 1);
	animation_add(ANIMAL.ROCKY, spr_animal_rocky, 0, 1);
	animation_add(ANIMAL.PICKY, spr_animal_picky, 0, 1);
	
	// Play the correct animation
	animation_play(animator, animal_type);
	
	//When creating
	y_speed = -4;
	grav = 0.21875;
	facing = 0;
	triggered = false;
	delay = 0;