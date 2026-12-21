/// @description Dev menu
	game_set_speed(60, gamespeed_fps);
	
	// Create the dev menu if sheel isn't open
	if(keyboard_check_pressed(vk_escape) && !instance_exists(obj_dev_menu) && !obj_shell.isOpen)
		instance_create_depth(0, 0, -99999, obj_dev_menu);
	
	// Destroy just in case
	if(!global.dev_mode) 
		instance_destroy();
	
	// Decrement the fade timer
	selection_fade_timer = max(selection_fade_timer-1, 0);
	
	//Go to level select
	if(keyboard_check_pressed(ord("M")) && !obj_shell.isOpen)
	{
		fade_to_room(rm_stage_select, 4);
		music_set_fade(FADE.OUT, 5);
	}
	
	//Toggle debug mode
	if(keyboard_check_pressed(vk_f5) && instance_exists(obj_shell)) 
		obj_shell.isOpen = !obj_shell.isOpen;
	
	if(!obj_shell.isOpen)
	{
		// Enter debug state
		if(keyboard_check_pressed(vk_tab))
			debug = !debug;
		
		// Toggle HUD render visibility
		if(keyboard_check_pressed(ord("B")) && instance_exists(obj_hud)) 
			obj_hud.render = !obj_hud.render;
		
		// Toggle title card visibility
		if(keyboard_check_pressed(ord("T"))) 
			global.title_card = !global.title_card;
			
		// Toggle collision visibility
		if(keyboard_check_pressed(vk_f9)) 
			show_collision = !show_collision;
		
		// Toggle hitbox and tile collision visibility
		if(keyboard_check_pressed(vk_f8)) 
			show_hitbox = !show_hitbox;
		
		// Toggle FPS visibility
		if(keyboard_check_pressed(vk_f3)) 
			show_fps = !show_fps;
		
		// Toggle mute music
		if(keyboard_check_pressed(ord("N"))) 
			global.bgm_volume = (global.bgm_volume * -1) mod 2;
		
		// Toggle entity debug menu
		if(keyboard_check_pressed(vk_f7))
			show_player = !show_player;
		
		// Toggle culling visibility
		if(keyboard_check_pressed(vk_f12)) 
			show_culling = !show_culling;
		
		// Change window size
		if(keyboard_check_pressed(vk_f4)) 
		{
			// Change the value and modulate it
			global.window_size = math_wrap(global.window_size + 1, 1, global.window_size_limit);
			game_call_window_resize();
		}
		
		// Restart level
		if(keyboard_check_pressed(vk_f2))
		{
			fade_to_room(room, 5);
			music_set_fade(FADE.OUT, 5);
		}
		
		// Restart game
		if(keyboard_check_pressed(vk_f1)) 
			game_restart();
		
		// Change the player
		if(keyboard_check_pressed(vk_f10))
		{
			// Change character index
			global.character = (global.character + 1) mod CHAR.ALL;
			
			// Reset main player's animation list
			with(obj_player)
			{
				player_animation_list();
				animator_reset(animator);
			}
			
			// Reset the special stage player's animation list
			with(obj_bss_controller) 
				bss_setup_character();
		}
		
		// Slow the game down
		if(keyboard_check(vk_f6)) 
			game_set_speed(5, gamespeed_fps);
			
		// Speed the game up
		if(keyboard_check(vk_backspace)) 
			game_set_speed(240, gamespeed_fps);
	
		// Stop if player doesn't exist
		if(!instance_exists(obj_player)) 
			exit;
	
		// Clear the act
		if(keyboard_check_pressed(ord("V")) && !instance_exists(obj_act_clear))
		{
			instance_create_layer(0, 0, "Utilities", obj_act_clear);
			obj_level.act_transition = false;
		}
		
		// Add rings
		if(keyboard_check(ord("1")))
		{
			global.rings++;
			sound_play(sfx_ring);
		}
		
		// Give the player extra life
		if(keyboard_check_pressed(ord("2")))
		{
			global.life++;
			music_play_jingle();
		}
		
		//Change shields
		if(keyboard_check_pressed(ord("3")))
			obj_player.shield = math_wrap(obj_player.shield + 1, -1, array_length(obj_player.shield_list) - 1);
		
		// Give the player invincibility
		if(keyboard_check_pressed(ord("4")))
		{
			obj_player.invincible = true;
			obj_player.invincible_timer = 1200;
			music_play(MUSIC.INVINCIBLE, Jingle);
		}
		
		// Give the player speed shoes
		if(keyboard_check_pressed(ord("5")))
		{
			obj_player.speed_shoes_flag = true;
			obj_player.speed_shoes = 1200;
			music_play(MUSIC.SPEEDSHOES, Jingle);
		}
		
		// Combine Rings
		if(keyboard_check_pressed(ord("6")))
		{
			obj_player.combinering = 1;
			sound_play(sfx_combinering);
		}
		
		// Hurt the player
		if(keyboard_check_pressed(ord("7")))
			player_hurt(obj_player.x + obj_player.facing);
		
		// Kill the player
		if(keyboard_check_pressed(ord("8")))
			player_hurt(0, KNOCKOUT.DIE);
		
		// Toggle teleport
		if(keyboard_check_pressed(vk_space) && instance_exists(obj_debug_teleport))
		{
			var t = instance_find(obj_debug_teleport, teleport_id);
		
			obj_player.x = t.x;
			obj_player.y = t.y;
			obj_camera.camera_x = t.x;
			obj_camera.camera_y = t.y;
			
			obj_camera.target_x = obj_camera.camera_x;
			obj_camera.target_y = obj_camera.camera_y - 16;
			obj_camera.target_right = room_width;
			obj_camera.target_top = 0;
			obj_camera.target_bottom = room_height;
			obj_camera.limit_right = room_width;
			obj_camera.limit_top = 0;
			obj_camera.limit_bottom = room_height;
			
			teleport_id++;
			teleport_id %= instance_number(obj_debug_teleport);
		}
	}
		
	//Change player debug flag
	obj_player.debug = debug;
	
	// Copies data from object nearest to the mouse
	instance_near_mouse = instance_nearest(mouse_x,mouse_y,all)
	var instance_mouse_ind = noone;
	
	// Check if the instance near the mouse is actually near the mouse
	if(!(abs(instance_near_mouse.x - mouse_x) < 32 && abs(instance_near_mouse.y - mouse_y) < 32))
		instance_near_mouse = noone;
	else 
		instance_mouse_ind = instance_near_mouse.object_index;
	
	// If the submenu is enabled, disable it when right-clicking
	if(mouse_check_button_pressed(mb_right) && curr_submenu.enabled) 
		curr_submenu.enabled = false;
	
	if(show_player)
	{
		// Record dev message loop
		for(var i = 0; i < array_length(dev_record_keys); ++i)
		{
			var curr_inst = dev_record_keys[i];
			
			if(instance_exists(curr_inst))
			{
				var inst_name = string_replace(string(curr_inst.id),"ref instance ","");
				var obj_ind = "(" + string_replace(string(curr_inst.object_index),"ref object ","") + ")"
				var object_name = inst_name + obj_ind;
				
				if(!dev_msg_conf.show_rec_instance_index)
					object_name = object_name;
				
				if(!dev_msg_conf.show_rec_object_index)
					obj_name = inst_name
				
				var get_variable = variable_instance_get(curr_inst.id,dev_record[? curr_inst][0]);
				// If we get a boolean value, show as such
				var obj_variable = is_bool(get_variable) ? (get_variable ? "TRUE" : "FALSE") : string(get_variable);
				printd(object_name + " : " + obj_variable, dev_record[? curr_inst][1])
			}
		}
		
		// If we're not in debug mode, but we are in show player, and there's something near the mouse, do the following.
		if(!debug && instance_mouse_ind != noone) 
		{
			// Begin copying object
			if(mouse_check_button_pressed(mb_left)) 
			{
				// Checks to make sure that the object is not part of the debug list
				if(!array_contains(object_list,instance_near_mouse) && instance_mouse_ind != obj_effect && instance_mouse_ind != obj_dust_effect && instance_mouse_ind != obj_monitor_icon && instance_mouse_ind != obj_debris && instance_mouse_ind != obj_player) 
				{
					// Play grabbed sound
					sound_play(sfx_scoretally)
				
					debug_add_instance(instance_near_mouse);
					grabbed_data_anim = [instance_near_mouse.x,instance_near_mouse.y,60]
				}
				// if it doesn't work out, play this sound
				else 
					sound_play(sfx_boss_hit);
			}
			
			// If right clicking
			if(mouse_check_button_pressed(mb_right)) 
			{
				instance_selected = instance_near_mouse;
				curr_submenu.enabled = true;
				curr_submenu.name = object_get_name(instance_selected.object_index);
				curr_submenu.instance_keys = variable_instance_get_names(instance_selected);
				curr_submenu.selected_instance_length = variable_instance_names_count(instance_selected);
			}
		}
	}
	
	// If the object menu is enabled, update the variables within the menu
	if(curr_submenu.enabled) 
	{
		if(instance_exists(instance_selected)) 
		{
			for(var i = 0; i < curr_submenu.selected_instance_length; ++i) 
			{
				curr_submenu.selected_instance_var[$ curr_submenu.instance_keys[i]] = variable_instance_get(instance_selected,curr_submenu.instance_keys[i])
			}
		}
		else 
			curr_submenu.enabled = false;
	}
	
	// Disable not in debug mode
	if(!debug) 
		exit;
	
	var c = view_camera[view_current];
		cx = camera_get_view_x(c);
		cy = camera_get_view_y(c);
	
	var curr_table = noone;
	var obj_ind = object_list[object_select];
	
	if(ds_map_exists(attribute_mod,obj_ind))
		curr_table = attribute_mod[? obj_ind].table;
	
	// Set variables for scale
	var temp_x_scale = 0,
		temp_y_scale = 0;
	
	if(mouse_check_button_pressed(mb_left)) 
	{
		mouse_clicked_pos_x = mouse_x
		mouse_clicked_pos_y = mouse_y
	}
		
	cursor_x = mouse_x - cx;
	cursor_y = mouse_y - cy;
	
	var check_shift = keyboard_check(vk_lshift),
		mouse_wheel_v = mouse_wheel_up() - mouse_wheel_down();
	
	if(check_shift) 
	{
		// Change scale of object
		if(keyboard_check_pressed(ord("X"))) object_flip[0] *= -1;
		if(keyboard_check_pressed(ord("Y"))) object_flip[1] *= -1;
		
		// Change attributes of object
		if(mouse_wheel_v != 0 && curr_table != noone)
		{
			attribute_select = math_wrap(attribute_select+mouse_wheel_v,0,array_length(curr_table)-1);
			selection_fade_timer = 100;
			object_select_dir = 0;
		}
	}
	else 
	{
		//The scroll!
		if(mouse_wheel_v != 0)
		{
			object_select += mouse_wheel_v;
			object_select_dir = mouse_wheel_v;
			selection_fade_timer = 100;
			attribute_select = 0;
		}
	}
	
	// Update object selection
	object_select = math_wrap(object_select, -1, array_length(object_list) - 1);
	
	//Spawn the object
	if((mouse_check_button_pressed(mb_left) && !keyboard_check(vk_lshift)) || (mouse_check_button_released(mb_left) && keyboard_check(vk_lshift)))
	{
		// creates tangible clone of the metadata for us to modify
		var obj_list_str = object_list_metadata[object_select]
		var spawn_vars = variable_clone(obj_list_str,array_length(struct_get_names(obj_list_str)));
		
		// Set flip of object
		spawn_vars.image_xscale *= object_flip[0];
		spawn_vars.image_yscale *= object_flip[1];
		
		// Set attributes of object from attribute_mod
		if(ds_map_exists(attribute_mod,obj_ind))
		{
			spawn_vars[$ attribute_mod[? obj_ind].attribute] = curr_table[math_wrap(attribute_select,0,array_length(curr_table)-1)]
		}
		var obj = instance_create_layer(cursor_x + cx, cursor_y + cy, "Objects", obj_ind,spawn_vars);
		
		// set the variant of the object to that defined in attribute_mod
		
		if(obj_ind == obj_capsule)
		{
			obj_level.act_transition = false;	
		}
	}
	
	//Object loop
	for(var i = 0; i < array_length(object_list); i++)
	{
		var mouse_overlap = instance_position(cursor_x + cx, cursor_y + cy, object_list[i])

		if(mouse_overlap && (mouse_check_button_pressed(mb_right)))
		{
			// in case it's the player we overlap
			if(mouse_overlap.object_index != obj_player)
			instance_destroy(mouse_overlap);
		}
	}
