/// @description Script
	//Update the animator
	animator_update(animator);
	
	//Get player's instance
	var player = player_find(0);
	var c = player_act_solid()
	
	//Get player's speed
	var player_speed = player.x_speed;
	
	if(c == COLLISION.LEFT && sign(image_xscale) == 1 || c == COLLISION.RIGHT && sign(image_xscale) == -1)
	{
		triggered = true;
		animator.animation_finished = false;
		
		//skip the first, idle frame to have the animation start immediatly
		animation_set_frame(animator, 1);
		
		if(!sound_trigger)
		{
			if(global.mania_spring == false)
				player.x = sign(image_xscale) == 1 ? bbox_left + 8 - player.wall_w : bbox_right - 8 + player.wall_w;
			
			sound_play(sfx_spring);
		}
		
		if(player.ground && !detach_sides || player.ground && player.mode == 0 && detach_sides)
		{
			player.ground_speed = -spring_power * sign(image_xscale) * player.y_dir;
			player.facing = -sign(image_xscale) * player.y_dir;
			player.control_lock = 20;
			player.skid_timer = 0;
		}
		else
		{
			player.ground = false;
			player.x_speed = -spring_power * sign(image_xscale);
			player.facing = -sign(image_xscale);	
		}
		
		//Knuckles fix
		if(player.state = player_state_glide || player.state = player_state_knuxslide || player.state = player_state_wallclimb) 
		{
			player.state = player_state_normal;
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
	
	sound_trigger = !!c;