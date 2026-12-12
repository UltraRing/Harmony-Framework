/// @self								obj_dev_menu
/// @description						Function used for adding a character entry to the dev menu
/// @param {String} character_name		Name of the character
function dev_menu_add_character(character_name)
{
	char_name[character_id] = character_name;
	character_id++;
}

/// @self								obj_dev_menu
/// @description						Function used for adding a category to the dev menu
/// @param {String} name				Name of the category
function dev_menu_add_category(name)
{
	scene_id = 0;
	category_name[category_id] = name;
	category_id++;
}

/// @self								obj_dev_menu
/// @description						Function used for adding a room entry to the dev menu
/// @param {String} name				Name of the room
/// @param {Asset.GMRoom} room_id		The room asset
function dev_menu_add_entry(name, room_id)
{
	scene_name[category_id][scene_id] = name;
	scene_room[category_id][scene_id] = room_id;
	scene_id++;
}

/// @self								obj_dev_menu
/// @description						Function used for adding an option entry (Only for global values)
/// @param {String} name				Name of the option
/// @param {String} variable			Name of the global variable
/// @param {Real} minimum				Minimum value
/// @param {Real} maximum				Maximum value
/// @param {Real} number				The amount of steps to change the option
function dev_menu_add_option_number(name, variable, minimum, maxium, number = 1.0)
{
	option_name[option_id] = name;
	option_variable[option_id] = variable;
	option_number[option_id] = number
	option_min[option_id] = minimum;
	option_max[option_id] = maxium;
	option_flag[option_id] = false;
	option_id++;
}

/// @self								obj_dev_menu
/// @description						Function used for adding an option entry (Flag options | Only for global values)
/// @param {String} name				Name of the option
/// @param {String} variable			Name of the global variable
function dev_menu_add_option_flag(name, variable)
{
	option_name[option_id] = name;
	option_variable[option_id] = variable;
	option_flag[option_id] = true;
	option_id++;
}

/// @self								obj_dev
/// @description						Function used to initialize all advanced functionality within the dev object
function dev_init()
{
	global.object_index = asset_get_ids(asset_object);
	for(var i = 0; i < array_length(global.object_index); ++i)
	{
		global.object_index_str[i] = string_replace(string(global.object_index[i]), "ref object ", "");
	}
	global.font_index = asset_get_ids(asset_font);
	global.sprite_index = asset_get_ids(asset_sprite);
	global.sound_index = asset_get_ids(asset_sound);
	global.tile_index = asset_get_ids(asset_sound);
	global.script_index = asset_get_ids(asset_script);
	global.shader_index = asset_get_ids(asset_shader);
	global.sequence_index = asset_get_ids(asset_sequence);
	global.room_index = asset_get_ids(asset_room);
	for(var i = 0; i < array_length(global.room_index); ++i)
	{
		global.room_ids[i] = asset_get_index(global.room_index[i]);
		global.room_id_list[i] = string(global.room_ids[i]) + " - " + string(global.room_index[i]);
	}
	global.particle_index = asset_get_ids(asset_particlesystem);
	global.animcurve_index = asset_get_ids(asset_animationcurve);
	global.timeline_index = asset_get_ids(asset_timeline);
	global.init_vars = variable_instance_get_names(global);
}

/// @self								obj_dev
/// @description						Function used for adding an instance into the debug code
/// @param {Asset.GMObject} instance	The instance to add
function debug_add_instance(instance)
{
	with(obj_dev)
	{
		// If there's an instance to reference off of, prefer reference over creating a new object.
		if(instance_exists(instance))
		{
			array_push(object_list,instance.object_index)
				
			// Grabs meta data for object
			var meta_data = variable_instance_get_names(instance)
			object_list_metadata[object_list_length] = {};
			for(var i = 0; i < array_length(meta_data); ++i) {
				object_list_metadata[object_list_length][$ meta_data[i]] = variable_instance_get(instance, meta_data[i]);
			}
			object_list_metadata[object_list_length].image_xscale = instance.image_xscale;
			object_list_metadata[object_list_length].image_yscale = instance.image_yscale;
			object_list_metadata[object_list_length].image_angle = instance.image_angle;
			object_list_metadata[object_list_length].sprite_index = instance.sprite_index;
		}
		else
		{
			// Create a reference object if the object we want to add does not exist
			var temp_obj = instance_create_depth(0,0,0,instance)
			array_push(object_list,temp_obj.object_index)
				
			// Grabs meta data for object
			var meta_data = variable_instance_get_names(temp_obj)
			object_list_metadata[object_list_length] = {};
			for(var i = 0; i < array_length(meta_data); ++i) {
				object_list_metadata[object_list_length][$ meta_data[i]] = variable_instance_get(temp_obj, meta_data[i]);
			}
			object_list_metadata[object_list_length].image_xscale = temp_obj.image_xscale;
			object_list_metadata[object_list_length].image_yscale = temp_obj.image_yscale;
			object_list_metadata[object_list_length].image_angle = temp_obj.image_angle;
			object_list_metadata[object_list_length].sprite_index = temp_obj.sprite_index;
			instance_destroy(temp_obj);
		}
		object_list_length++;
	}
}

/// @self								obj_dev_menu
/// @description						Function used for showing dev messages in-game
/// @param {Real} variable				Variable data
/// @param {Real} dev_id				Specific row to change(-1 for automatic | Max 31)
function show_dev_message(variable, dev_id = -1) {
	if(global.dev_mode)
	{
		if(dev_id == -1) { 
			array_push(obj_dev.dev_messages, string(variable));
			obj_dev.dev_messages_length = max(obj_dev.dev_messages_length+1, 32);
		}
		else{
			obj_dev.dev_messages[dev_id] = variable;
		}
	}
}

/// @self								obj_dev_menu
/// @description						Function used for recording values from other objects
/// @param {Asset.GMObject} obj		The object to record
/// @param {String} variable			Variable name(in string) to record
/// @param {Real} dev_id				Specific row to change(Max 31)
function show_record_message(obj, variable, dev_id) {
	if(global.dev_mode)
	{
		if(dev_id >= 0)
		{
			if(ds_map_exists(obj_dev.dev_record, obj))
			{
				var old_ind = obj_dev.dev_record[? obj][1]
				printd("",old_ind);
				ds_map_delete(obj_dev.dev_record, obj);
				obj_dev.dev_record_keys = ds_map_keys_to_array(obj_dev.dev_record);
			}
			ds_map_add(obj_dev.dev_record,obj,[variable,dev_id]);
			obj_dev.dev_record_keys = ds_map_keys_to_array(obj_dev.dev_record);
		}
		
	}
}

/// @self								obj_dev_menu
/// @description						Function used for removing recorded values from other objects
/// @param {Asset.GMObject} obj		The object to remove
function show_remove_record_message(obj) {
	if(global.dev_mode)
	{
		var old_ind = obj_dev.dev_record[? obj][1]
		ds_map_delete(obj_dev.dev_record, obj);
		obj_dev.dev_record_keys = ds_map_keys_to_array(obj_dev.dev_record);
		
		printd("",old_ind);
	}
}

// Alias for Harmony's dev message
#macro printd show_dev_message

// Alias for Harmony's record message
#macro printr show_record_message

// Alias for Harmony's record removal
#macro printdel_r show_remove_record_message

// Alias for gamemaker's debug message
#macro printf show_debug_message

// Alias for gamemaker's debug message
#macro printf_ext show_debug_message_ext

// Alias for gamemaker's warning message
#macro printw show_error

// Alias for gamemaker's question message
#macro printq show_question

// Alias for gamemaker's question message async
#macro printqa show_question_async

// Alias for gamemaker's message
#macro printm show_message

// Alias for gamemaker's message async
#macro printma show_message_async