/// @description Script
	//Update the animator
	animator_update(animator);
	
	var c = player_collide_object();
	//Hit from the bottom
	if(c && !triggered && !inside_trigger)
	{
		//Spring code
		animator.animation_finished = false;
		inside_trigger = true;
		triggered = true;
		
		//skip the first, idle frame to have the animation start immediatly
		animation_set_frame(animator, 1);
			
		//Player stuff
		var player = instance_nearest(x, y, obj_player)
		
		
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
			{
				if(player.y_speed < player.x_speed)
				{
					player.x = sign(image_xscale) == 1 ? bbox_left + 8 - player.wall_w : bbox_right - 8 + player.wall_w;
					player.y += sign(image_yscale) * 8;
				}
				else
				{
					player.x += sign(image_xscale) * 8;
					player.y = sign(image_yscale) == 1 ? bbox_top + 8 - player.hitbox_h : bbox_bottom - 8 + player.hitbox_h;
				}
			}
			
			// Play spring sound
			sound_play(sfx_spring);
		}
		sound_trigger = false;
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