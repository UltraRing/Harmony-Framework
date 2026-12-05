/// @description Script
	//Update the animator
	animator_update(animator);
	
	var c = semi_solid ? player_act_semi_solid() : player_act_solid();
	var player = player_find(0);
	var m = detach_sides ? 0 : player.mode;
	
	// Right-side up spring
	if(c == COLLISION.TOP && sign(image_yscale) == 1 && !semi_solid || c 
	&& sign(image_yscale) == 1 && semi_solid)
	{
		animator.animation_finished = false;
		triggered = true;
		
		//skip the first, idle frame to have the animation start immediatly
		animation_set_frame(animator, 1);
		
		if(!sound_trigger)
		{
			if(global.mania_spring == false)
				player.y = bbox_top + 8 - player.hitbox_h;	
			
			// Play spring sound
			sound_play(sfx_spring);
		}
		sound_trigger = false;
		switch(m)
		{
			case 0:
			player.ground = false;
			player.y_speed = -spring_power;
			player.state = player_state_spring;
			break;
			
			case 1:
			case 3:
			player.facing = player.x_dir;
			player.ground_speed = spring_power * player.x_dir;
			break;
		}
	}
	
	if(c == COLLISION.BOTTOM && sign(image_yscale) == -1 && !semi_solid)
	{
		animator.animation_finished = false;
		triggered = true;

		//skip the first, idle frame to have the animation start immediatly
		animation_set_frame(animator, 1);
		
		if(!sound_trigger)
		{
			if(global.mania_spring == false)
				player.y = bbox_bottom - 8 + player.hitbox_h;	
			
			// Play spring sound
			sound_play(sfx_spring);
		}
			
		switch(m)
		{
			case 0:
			player.ground = false;
			player.y_speed = spring_power;
			player.state = player.force_roll ? player_state_roll : player_state_normal;
			break;
			
			case 1:
			case 3:
			player.facing = -player.x_dir;
			player.ground_speed = -spring_power * player.x_dir;
			break;
		}		
	}
	
	//Reset the trigger
	if(animation_has_finished(animator) && triggered) 
	{
		triggered = false;
	}
	
	//Stop the animation
	if(!triggered) 
	{
		animation_set_frame(animator, 0);
	}
	
	// Genius at its finest
	sound_trigger = !!c;