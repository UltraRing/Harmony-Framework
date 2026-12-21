/// @description Values
	//Object list values:
	object_list = [obj_ring, obj_monitor, obj_spring_vertical, obj_spring_horizontal, obj_spring_diagonal, obj_spikes_vertical, obj_spikes_horizontal, obj_checkpoint, obj_battery_ring, obj_solid_object, obj_signpost, obj_capsule, obj_animal, obj_player];
	object_list_length = array_length(object_list);
	object_list_length_start = object_list_length;
	
	selection_fade_timer = 0;
	object_list_metadata = [];
	
	for(var i = 0; i < object_list_length; ++i)
		object_list_metadata[i] = 
		{
			image_xscale : 1, 
			image_yscale : 1
		};
	
	// the index is the object that can be modified, attribute is the attribute to modify, and table is the attributes that can be modified within the entry
	attribute_mod = ds_map_create();
	
	// Sets attributes for obj_monitor
	attribute_mod[? obj_monitor] = 
	{
		attribute : "monitor_type", 
		table : [MONITOR.RINGS, MONITOR.SHIELD, MONITOR.BUBBLE_SHIELD, MONITOR.ELECTRIC_SHIELD, MONITOR.FIRE_SHIELD, MONITOR.SPEED_SHOES, MONITOR.INVINCIBLE, MONITOR.EXTRA_LIFE, MONITOR.EGGMAN, MONITOR.COMBINE_RING],
		sprite : [spr_monitor_icon_10ring, spr_monitor_icon_shield,spr_monitor_icon_bubble_shield,spr_monitor_icon_electric_shield,spr_monitor_icon_fire_shield,spr_monitor_icon_shoes,spr_monitor_icon_inv,spr_monitor_static,spr_monitor_icon_eggman,spr_monitor_icon_combine_ring],
		offset : [0, -4],
		names : ["10RING", "SHIELD", "BUBBLE", "ELEC", "FIRE", "SHOES", "INV", "1-UP", "EGGMAN", "COMBINE"]
	};
	
	// Sets attributes for obj_spring_diagonal
	attribute_mod[? obj_spring_diagonal] = 
	{
		attribute : "spring_type", 
		table : ["Yellow", "Red"],
		sprite : [spr_spring_diagonal_yellow,spr_spring_diagonal_red],
		replace : true,
		names : ["YELLOW", "RED"]
	};
	
	// Sets attributes for obj_spring_vertical
	attribute_mod[? obj_spring_vertical] = 
	{
		attribute : "spring_type", 
		table : ["Yellow", "Red"],
		sprite : [spr_spring_vertical_yellow,spr_spring_vertical_red],
		replace : true,
		names : ["YELLOW", "RED"]
	};
	
	// Sets attributes for obj_spring_horizontal
	attribute_mod[? obj_spring_horizontal] = 
	{
		// The attribute to change(I really only expect 1 per object)
		attribute : "spring_type",
		// The different variables that can change within the defined attribute
		// *note : you really only need attribute and table in order to create a new attribute mod
		table : ["Yellow", "Red"],
		// The sprites representing the change to the attribute in the table
		// *note : change offset by adding offset : [X, Y]
		sprite : [spr_spring_horizontal_yellow,spr_spring_horizontal_red],
		// Add and enable this replace variable to only show the sprite defined above
		replace : true,
		// Add names to show the names defined within the array rather than just a number
		names : ["YELLOW", "RED"]
	};
	
	// The current selected object within debug mode
	object_select = 0;
	object_select_dir = 0;
	
	// The current attribute selected(if the attribute applies)
	attribute_select = 0;
	debug = false;
	
	// Which direction the object is oriented before being placed
	object_flip = [1,1];
	
	// Enable F9
	show_collision = false;
	
	// Enable F8
	show_hitbox = false;
	
	// Enable F7
	show_player = false;
	
	// Enable F3
	show_fps = false;
	
	// Enable F12
	show_culling = false;
	
	// Start Shell
	shell_open = false;
	store_truefps = fps_real;
	alarm[0] = 10;
	caption = window_get_caption();
	teleport_id = 0;
	
	cursor_x = WINDOW_WIDTH / 2;
	cursor_y = WINDOW_HEIGHT / 2;
	debug_use_analog = true;
	
	// objects required for the dev menu to show up
	// If add more objects to this dev menu that requires other objects, set them here
	required_objects = [obj_player, obj_level];
	in_excluded_room = false;
	
	depth = -1000;

	// The object the mouse is nearest to
	instance_near_mouse = noone;
	
	// The object selected to be used
	instance_selected = noone;
	
	// The list of tiles being detected;
	// 0 - X
	// 1 - Y
	// 2 - LAYER
	// 3 - TILEMAP ID
	tiles_detected = [[]];
	
	// How many there are
	tiles_detected_length = 0;
	
	// Setting dev_messages variable to blank
	for(var i = 0; i < 32; ++i)
		dev_messages[i] = "";	
	
	// The amount of messages currently on screen
	dev_messages_length = 0;
	
	// The map of debug recorders
	// *note : mapped with the object it's recording
	// 0 - variable string
	// 1 - dev id
	dev_record = ds_map_create();
	
	// Keys for every part of the map
	dev_record_keys = [];
	
	// A configuration for the dev messages(they got too big)
	dev_msg_conf = 
	{
		show_rec_object_index : false,
		show_rec_instance_index : true,
		wrap_lines : false
	};
	
	// For the player menu shader
	graded_surf = surface_create(WINDOW_WIDTH * 2, WINDOW_HEIGHT * 2);
	
	// PLAYER DEBUG
	player_debug_values = ["character","mode","plane","facing","x","y","x_speed", "y_speed","x_dir","y_dir","ground","ground_speed","ground_angle","visual_angle","control_lock"]
	player_debug_length = array_length(player_debug_values);
	
	// OBJECT DEBUG
	// *not : originally, this menu would show up directly at the object being debugged.
	// After right-clicking the object, you would see the attributes appear one-by-one.
	// This was removed since there was visibility issues.
	// I keep the unused variables here for anyone who wants to try to recreate that original menu.
	grabbed_data_anim = [0,0,0] // x, y, timer
	curr_submenu =
	{
		enabled : false,							// Unused enable flag for F7 menu
		x_pos : 0,									// Unused X pos of F7 menu
		y_pos : 0,									// Unused Y pos of F7 menu
		x_scale : 0,								// Unused X scale of F7 menu
		y_scale : 0,								// Unused Y scale of F7 menu
		name : "",									// Name of the object
		instance_keys : [],							// The variables from the object
		selected_instance_var : {},					// A struct of all the variables
		selected_instance_length : 0				// The length of selected variables
	}
	
	// Where the mouse had clicked(for scaling)
	mouse_clicked_pos_x = 0
	mouse_clicked_pos_y = 0