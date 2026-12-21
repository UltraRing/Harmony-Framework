/// @description Script
	//Update the animator
	animator_update(animator);
	
	var c = player_collide_object();//semi_solid ? player_act_semi_solid() : player_act_solid();
	//Hit from the bottom
	if(c && !triggered && !inside_trigger)
	{
		//Player stuff
		var player = instance_nearest(x, y, obj_player)
		
		if(!global.mania_spring && (sign(player.y_speed) == sign(image_yscale) || player.ground))
		{
			//Spring code
			animator.animation_finished = false;
			inside_trigger = true;
			triggered = true;
		
			//skip the first, idle frame to have the animation start immediatly
			animation_set_frame(animator, 1);
		
			//Player Stuff
			with(player)
			{
				state = player_state_spring;
				x_speed = -other.spring_power * sign(other.image_xscale);
				y_speed = -other.spring_power * sign(other.image_yscale);
				ground = false;
				ground_angle = 0;

			}
			if(!sound_trigger)
			{
				if(global.mania_spring == false)
					player.y += sign(image_yscale)*8;
			}
			sound_trigger = false;
			
			// Play spring sound
			sound_play(sfx_spring);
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
	
	sound_trigger = !!c;