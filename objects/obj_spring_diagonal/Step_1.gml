/// @description Script
	//Update the animator
	animator_update(animator);
	
	//Hit from the bottom
	if(player_collide_object() && !triggered && !inside_trigger)
	{
		//Spring code
		animator.animation_finished = false;
		inside_trigger = true;
		triggered = true;
		
		//skip the first, idle frame to have the animation start immediatly
		animation_set_frame(animator, 1);
		
		sound_play(sfx_spring);
			
		//Player stuff
		var player = instance_nearest(x, y, obj_player)
		
		if(global.mania_spring == false)
		{
			player.x += 8 * sign(image_xscale)
			player.y += 8 * sign(image_yscale)
		}
		
		with(player)
		{
			state = player_state_spring;
			x_speed = -other.spring_power * sign(other.image_xscale);
			y_speed = -other.spring_power * sign(other.image_yscale);
			ground = false;
			ground_angle = 0;

		}
	}

	//Reset the inside trigger
	if(!player_collide_object())
	{
		inside_trigger = false;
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