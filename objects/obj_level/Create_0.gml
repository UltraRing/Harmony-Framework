/// @description Setup
	instance_list = ds_list_create();
	
	disable_timer = false;
	badnik_chain = 0;
	platform_oscillate_timer = 0;
	level_state = LEVEL_STATE.NORMAL;
	
	//====================================================//
	//				 **DEFAULT STAGE SETUP**			  //
	//====================================================//
	
	//Set stage music and loop points
	stage_music = MUSIC.TECHDEMO_TOWER;
		
	//Set level name
	stage_name = "Empty Level";
		
	//Set stage act
	act = 1;
		
	//Is next level doing act transition
	act_transition = false;
		
	//Animal array
	animal = [ANIMAL.FLICKY, ANIMAL.CUCKY, ANIMAL.RICKY];
		
	//Next level
	next_level = room;
	
	// Set the base collision index
	global.collision_index = COL_INDEX.GLOBAL;