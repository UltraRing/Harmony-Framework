/// @self					obj_player	
/// @description			Function that handles player's invincibility, speed shoes and super form
function player_inv_speed()
{
	// Stop super jingle if you aren't super
	if(asset_get_index((obj_global.music.playing[Jingle])) == j_super && !super) 
		music_stop_jingle(true, 1);	
	
	// If you're not super
	if(!super) 
	{
		// Decrement timers
		speed_shoes = max(speed_shoes - 1, 0);
		insta_shield_invincible = max(insta_shield_invincible - 1, 0);
		
		// If you're not knocked-out, decrement the invincible timer
		if(state != player_state_knockout)
			invincible_timer = max(invincible_timer - 1, 0);
		
		// Adjust flags
		speed_shoes_flag = (speed_shoes > 0);
		
		// If the invincible timer is 0 but the boolean is still true, set it to false
		if(invincible_timer == 0 && invincible)
			invincible = false;
	
		// Stop jingle if you don't have speed shoes
		if(asset_get_index((obj_global.music.playing[Jingle])) == j_speedshoe && speed_shoes == 0)
			music_stop_jingle(true, 1);
	
		// Stop jingle if you aren't invincible
		if(asset_get_index((obj_global.music.playing[Jingle])) == j_invincible && !invincible)
			music_stop_jingle(true, 1);
		
		// Invincible sparkles
		if(!instance_exists(obj_invincible_sparkles) && invincible)
		{
			var a = instance_create_depth(x, y, depth - 10, obj_invincible_sparkles);
			a.player = id;
		}
		
		// Return to normal color smoothly if lost super
		if (super_color > 0)
			if (FRAME_TIMER mod 4 == 0)
				super_color--;
	} 
	else 
	{
		// Reset stats
		speed_shoes = 0;
		invincible_timer = 1;
		invincible = true;
		
		// Play the super jingle if you're done transforming
		if(obj_global.music.play_data[Jingle] != "j_super" && transform_timer < 25) 
			music_play(MUSIC.SUPER, Jingle);	
		
		// Destroy invincible sparkles
		if(instance_exists(obj_invincible_sparkles))
			instance_destroy(obj_invincible_sparkles);
		
		// Palette cycle
		if(super_color > 0)
		{
			// Increment the color index every 6 frames
			if(FRAME_TIMER mod 6 == 0)
				super_color++;
			
			// If the color index is bigger than the palette size, loop back to the loop point 
			if(super_color >= SUPER_PALETTE_SIZE)
				super_color = SUPER_PALETTE_LOOP
		}
		
		// If you're finished playing the transformation animation and the color index is equal to 0, increment it
		if(animation_is_playing(animator, ANIM.TRANSFORM) && animation_has_finished(animator) && super_color == 0)
			super_color++;
		
		// Particle effects
		if(transform_timer < 25) 
		{
			if(abs(ground_speed) >= 6)
				if(FRAME_TIMER mod 15 == 0)
					instance_create_particle(x, y, spr_effect_super_sparkle, 0.25, depth);
		
			if(FRAME_TIMER mod 10 == 0)
				instance_create_particle(x + random_range(-16, 16),y + random_range(-16, 16), spr_effect_super_aura, 0.5, depth -1, 0, -1);
		}
		
		// Every 60 frames (second), when you're done transforming
		if(transform_timer == 0 && FRAME_TIMER mod 60 == 0)
		{
			// Remove one ring
			global.rings--;
			
			// If there's 0 rings left, disable the super form
			if(global.rings <= 0)
				_player_super_disable();
		}
		
		// Exit conditions
		if(obj_level.disable_timer || knockout_type == KNOCKOUT.DIE || knockout_type == KNOCKOUT.DROWN) 
			_player_super_disable();
	}
}