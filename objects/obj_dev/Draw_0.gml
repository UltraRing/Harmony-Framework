/// @description Draw debug

	//Camera variables
	var c, cx, cy;
	c = view_camera[view_current];
	cx = camera_get_view_x(c);
	cy = camera_get_view_y(c);
	
	// temp
	draw_set_valign(fa_top);
	
	//Draw hitboxes
	if(show_hitbox && instance_exists(obj_level))
	{
		// Draw objects in the level object
		var obj_size = ds_list_size(obj_level.instance_list);
		draw_set_alpha(0.5);
		for(var i = 0; i < obj_size; ++i) {
			var curr_object = obj_level.instance_list[| i].inst_id;
			if(instance_exists(curr_object)) {
				with(curr_object) {
					// if the instance isn't on screen, why do anything with it?
					if(!instance_origin_on_screen(128,128,x,y)) i++;
					else {
						// Sets the color depending on the plane
						if(variable_instance_exists(self, "plane")) {
							switch(plane) {
								case PLANE.A:
									draw_set_colour(c_red)
								break;
								case PLANE.B:
									draw_set_colour(c_blue)
								break;
								default:
									draw_set_colour(c_white);
								break;
							}
						}
						else draw_set_colour(c_white)
				
						// Draws the rectangle for the object
						draw_rectangle(floor(bbox_left),floor(bbox_top),floor(bbox_right),floor(bbox_bottom),false);
				
						// Draws the point for the middle of the sprite
						draw_sprite(spr_point,0,floor(x),floor(y))
					}
				}
			}
		}
		// draw ALL objects
		var all_instances = instance_number(all);
		for(var i = 0; i < all_instances; ++i) {
			var curr_object = instance_id_get(i);
			if(!instance_exists(curr_object) || ds_list_find_index(obj_level.instance_list,curr_object) != -1) 
				continue;
			else
			{
				with(curr_object) {
					// if the instance isn't on screen, why do anything with it?
					if(!instance_origin_on_screen(32,32,x,y) || object_index == obj_player) i++
					else {
						// Sets the color depending on the plane
						if(variable_instance_exists(self, "plane")) {
							switch(plane) {
								case PLANE.A:
									draw_set_colour(c_red)
								break;
								case PLANE.B:
									draw_set_colour(c_blue)
								break;
								default:
									draw_set_colour(c_white);
								break;
							}
						}
						else draw_set_colour(c_white)
				
						// Draws the rectangle for the object
						draw_rectangle(floor(bbox_left),floor(bbox_top),floor(bbox_right),floor(bbox_bottom),true);
						
						draw_set_colour(c_white)
						// Draws the point for the middle of the sprite
						draw_sprite(spr_point,0,floor(x),floor(y))
					}
				}
			}
		}
		
		draw_set_alpha(1);
		draw_set_colour(c_white)
		if(global.debug_collision)
		{
			tiles_detected_length = array_length(tiles_detected);
		
			for(var i = 0; i < tiles_detected_length; ++i) 
			{
			// Draws the tiles
			var tilelayer, tileset, tile, _x, _y;
			_x = floor(tiles_detected[i][0]*16);
			_y = floor(tiles_detected[i][1]*16);
			if(_x > cx+global.window_width && _x < cx && _y > cy+global.window_width && _y < cy) i++;
				tilelayer = tiles_detected[i][3];  //Get tilelayer for the tileset
				tileset = tilemap_get_tileset(tilelayer);           //Get the used tileset
				tile = tilemap_get_at_pixel(tilelayer, _x, _y);     //Get current tile

				draw_set_alpha(1);
				// set the color of the collision tile
				switch(tiles_detected[i][2]) 
				{
					case "CollisionA":
						draw_set_colour(c_red);
						break;
					case "CollisionB":
						draw_set_colour(c_blue);
						break;
					case "CollisionSemi":
						draw_set_colour(c_yellow);
						draw_set_alpha(0.75);
						break;
					default:
						draw_set_colour(c_white)
						break;
				}
			
				var tile_info = tileset_get_info(tileset)
				var tile_index = tile_get_index(tile)
				if(tile_index < tile_info.tile_count)
					draw_tile(tileset, tile, 0, _x, _y);
						
				draw_set_colour(c_white)
				draw_set_alpha(1);
			}
			
			// Resets the tiles for the next frame
			tiles_detected = [];
			tiles_detected_length = 0;
		}
	}
	
			
	if(show_player && !debug && instance_exists(obj_player))
    {
        draw_set_font(global.font_small);
		
        //Draw hitbox
        draw_set_color(c_red);
        draw_set_alpha(0.7);
        draw_rectangle(floor(obj_player.x)-obj_player.wall_w - obj_player.hitbox_left_offset, floor(obj_player.y)-obj_player.hitbox_h - obj_player.hitbox_top_offset, floor(obj_player.x)+obj_player.wall_w + obj_player.hitbox_right_offset, floor(obj_player.y)+obj_player.hitbox_h + obj_player.hitbox_bottom_offset, false);
        draw_set_alpha(1);
        draw_set_color(c_white);
        
		// draw hitbox 
        draw_set_color(c_purple);
        draw_set_alpha(0.7);
        draw_rectangle(floor(obj_player.x)-obj_player.hitbox_w - obj_player.hitbox_left_offset, floor(obj_player.y)-obj_player.hitbox_h - obj_player.hitbox_top_offset, floor(obj_player.x)+obj_player.hitbox_w + obj_player.hitbox_right_offset, floor(obj_player.y)+obj_player.hitbox_h + obj_player.hitbox_bottom_offset, false);
        draw_set_alpha(1);
        draw_set_color(c_white);
		
        //Draw main sensors
        with(obj_player)
        {
			// Draw Lines
            draw_set_color(#ff38ff);
            draw_col_line_wall(-wall_h, -wall_w)
            draw_set_color(#ff5454);
            draw_col_line_wall(-wall_h, wall_w)
			if(y_speed >= 0 || ground) {
	            draw_set_color(#38ffa2);
	            draw_col_line(-hitbox_w+1, hitbox_h);
	            draw_set_color(#00f000);
	            draw_col_line(hitbox_w, hitbox_h);
			}
            draw_set_color(c_white);
            draw_col_line(0, hitbox_h);
			if(y_speed <= 0 && !ground) {
	            draw_set_color(#00aeef);
	            draw_col_line(-hitbox_w+1, -hitbox_h);
	            draw_set_color(#fff238);
	            draw_col_line(hitbox_w, -hitbox_h);
			}
            draw_set_color(c_white);
            
			// Draw Points
            draw_col_point_wall(-wall_h+1, -wall_w-1)
            draw_col_point_wall(-wall_h+1, wall_w)
			if(y_speed >= 0 || ground) {
	            draw_col_point(-hitbox_w+1, hitbox_h);
	            draw_col_point(hitbox_w, hitbox_h);
			}
            draw_col_point(0, hitbox_h);
			if(y_speed <= 0 && !ground) {
	            draw_col_point(-hitbox_w+1, -hitbox_h-1);
	            draw_col_point(hitbox_w, -hitbox_h-1);
			}
            draw_sprite(spr_point,0,floor(x)-1,floor(y))
			
			
			// Draw circle around electric shield
			if(shield == SHIELD.ELECTRIC)
				draw_circle(floor(x), floor(y), 64, true);
        }
    }
	
	if(show_fps)
	{
		// Make the HUD follow the camera
		draw_set_follow_camera();
		
		//Draw text in rectangle
		draw_set_font(global.font_small);
		draw_set_halign(fa_left);
		draw_text(0, global.window_height-8, "FPS: " + string(fps) + " " + "TRUE FPS:" +string(store_truefps));
		draw_text(0, global.window_height-16, "INSTANCES: " + string(instance_count));
		
		// Stop following
		draw_set_follow_end();
	}
	
	if(instance_exists(obj_level) && show_culling)
	{
		var inst;
		var count = ds_list_size(obj_level.instance_list);
		
		draw_state_push();
		
		draw_set_alpha(0.5);
		for (var i = 0; i < count; ++i)
		{
			// Get the object from the list
			inst = obj_level.instance_list[| i];
			
			if(!instance_exists(inst.inst_id))
				continue;
				
			if(inst.flag & CULL_FLAG.CHECK_ENTITY_POS)
				draw_rectangle_color(floor(inst.inst_id.x + inst.region.left), floor(inst.inst_id.y + inst.region.top), floor(inst.inst_id.x + inst.region.right), floor(inst.inst_id.y + inst.region.bottom), c_maroon, c_maroon, c_maroon, c_maroon, false)
			
			if(inst.flag & CULL_FLAG.CHECK_ENTITY_START)
				draw_rectangle_color(floor(inst.inst_id.xstart + inst.region.left), floor(inst.inst_id.ystart + inst.region.top), floor(inst.inst_id.xstart + inst.region.right), floor(inst.inst_id.ystart + inst.region.bottom), c_teal, c_teal, c_teal, c_teal, false)
		}
		
		draw_state_pop();
	}
	
	// Draw the debug cursor
	if(!debug && show_player) {
		
		draw_state_push();
		draw_set_font(global.font_debug)
		if(instance_near_mouse != noone) {
			var circle_size = 16+2*sin(FRAME_TIMER/8)
			with(instance_near_mouse) {
				draw_circle(x,y,circle_size,true)
				draw_sprite(spr_point,0,x,y);
				for(var i = 0; i < 4; ++i) {
					draw_line(x+(circle_size-2)*dcos(i*90+8*(FRAME_TIMER/4)), y+(circle_size)*dsin(i*90+8*(FRAME_TIMER/4)),x+(circle_size+2)*dcos(i*90+8*(FRAME_TIMER/4)), y+(circle_size+2)*dsin(i*90+8*(FRAME_TIMER/4)))
				}
			}
		}
		if(grabbed_data_anim[2] > 0) {
			grabbed_data_anim[1]--
			if(grabbed_data_anim[2]%8 > 4) {
				draw_set_halign(fa_center);
				draw_text(grabbed_data_anim[0], grabbed_data_anim[1], "GRABBED OBJECT");
				draw_set_halign(fa_left);
			}
		}
		grabbed_data_anim[2] = max(grabbed_data_anim[2]-1, 0)
		
		draw_state_pop();
	}
	
	//Disable not in debug mode
	if(!debug || !instance_exists(obj_player)) exit;
	var obj_ind = object_list[object_select];
	// Preview item left
	var left_select = math_wrap(object_select-1,0,object_list_length-1)
	var sprite_left = object_get_sprite(object_list[left_select]);
	draw_sprite_ext(sprite_left, 0, cursor_x + cx-24, cursor_y + cy-4,(object_list_metadata[left_select].image_xscale * object_flip[0])/2,(object_list_metadata[left_select].image_yscale * object_flip[1])/2,0,c_white,0.75*(clamp((abs(selection_fade_timer*object_select_dir))/100,0.0,1.0)));
	
	// Preview item right
	var right_select = math_wrap(object_select+1,0,object_list_length-1)
	var sprite_right = object_get_sprite(object_list[right_select]);
	draw_sprite_ext(sprite_right, 0, cursor_x + cx+24, cursor_y + cy-4,(object_list_metadata[right_select].image_xscale * object_flip[0])/2,(object_list_metadata[right_select].image_yscale * object_flip[1])/2,0,c_white,0.75*(clamp((abs(selection_fade_timer*object_select_dir))/100,0.0,1.0)));
	
	// Preview item
	var sprite = object_get_sprite(obj_ind);
	var obj_meta = object_list_metadata[object_select];
	printd(sprite_get_name(sprite),20);
	var sprite_pos = [cursor_x + cx + (ease_in_expo(max(selection_fade_timer-90,0)/10)*8*object_select_dir), cursor_y + cy + ease_in_expo(max(selection_fade_timer-90,0)/10)*8 * (1-abs(object_select_dir))];
	// For the attribute sprite
	if(ds_map_exists(attribute_mod,obj_ind))
	{
		// The things I do to get a replace function...
		if(variable_struct_exists(attribute_mod[? obj_ind], "replace"))
		{
			if(!attribute_mod[? obj_ind].replace)
			draw_sprite_ext(sprite, 0, sprite_pos[0], sprite_pos[1],obj_meta.image_xscale * object_flip[0], obj_meta.image_yscale * object_flip[1],0,c_white,0.75);
		}
		else
			draw_sprite_ext(sprite, 0, sprite_pos[0], sprite_pos[1],obj_meta.image_xscale * object_flip[0], obj_meta.image_yscale * object_flip[1],0,c_white,0.75);
			
		var offsets = [0,0];
		
		if(variable_struct_exists(attribute_mod[? obj_ind], "offset"))
		{
			offsets = attribute_mod[? obj_ind].offset;
		}
		if(variable_struct_exists(attribute_mod[? obj_ind], "sprite"))
		{
			var map_sprites = attribute_mod[? obj_ind].sprite;
			draw_sprite_ext(map_sprites[math_wrap(attribute_select,0,array_length(map_sprites))], 0, sprite_pos[0] + offsets[0] * object_flip[0], sprite_pos[1] + offsets[1] * object_flip[1], obj_meta.image_xscale * object_flip[0], obj_meta.image_yscale * object_flip[1],0,c_white,0.75);
		}
	}
	else
		draw_sprite_ext(sprite, 0, sprite_pos[0], sprite_pos[1],obj_meta.image_xscale * object_flip[0], obj_meta.image_yscale * object_flip[1],0,c_white,0.75);
	
	// Make the HUD follow the camera
	draw_set_follow_camera();
	
	//Draw info
	draw_set_font(global.font_small);
	draw_set_halign(fa_right);
	draw_text(global.window_width, 0,"PLAYER: " + string(floor(obj_player.x)) + " " + string(floor(obj_player.y)));
	draw_text(global.window_width, 8,"CAMERA: " + string(floor(obj_camera.camera_x)) + " " + string(floor(obj_camera.camera_y)));
	draw_text(global.window_width, 16,"CANVAS: " + string(room_width) + " " + string(room_height));
	
	draw_set_follow_end();
	
	// Debug mode object info
	draw_set_halign(fa_center);
	draw_set_font(global.font_small);
	
	// Whether the object was copied or not
	var metadata_text = (object_select >= object_list_length_start ? " (METADATA)" : "");
	// Attribute name
	var attribute_text = "";
	if(ds_map_exists(attribute_mod,obj_ind))
	{
		if(variable_struct_exists(attribute_mod[? obj_ind], "names"))
			attribute_text = " " + attribute_mod[? obj_ind].names[attribute_select];
		else
			attribute_text = " " + string(attribute_select)
	}
	draw_text(cursor_x + cx, cursor_y - 32 + cy, string_upper(object_get_name(obj_ind)+metadata_text+attribute_text));
		
	//if(mouse_check_button(mb_left) && keyboard_check(vk_lshift))
	//draw_rectangle(mouse_clicked_pos_x,mouse_clicked_pos_y,mouse_x,mouse_y,true);