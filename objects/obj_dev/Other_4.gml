	teleport_id = 0;
	in_excluded_room = false
	object_flip = [1,1];
	// Resets the tiles for the next frame
	tiles_detected = [];
	tiles_detected_length = 0;
	for(var i = 0; i < array_length(required_objects); ++i) {
		in_excluded_room |= !instance_exists(required_objects);
	}
	
	if(!in_excluded_room)
	{
		// Grab metadata for objects
		if(array_length(object_list_metadata) < object_list_length) {
			for(var i = 0; i < object_list_length; ++i) {
				object_list_metadata[i] = {};
				var obj = instance_create_depth(0,0,0,object_list[i])
				var obj_names = variable_instance_get_names(obj);		// Gets the names from the object
				for(var j = 0; j < variable_instance_names_count(obj); ++j) {
					object_list_metadata[i][$ obj_names[j]] = variable_instance_get(obj, obj_names[j]);		// Adds values
				}
				instance_destroy(obj);
			}
		}
	}
	if(debug) {
		with(obj_player)
		{
			state = player_state_normal;
			animation_play(animator,ANIM.STAND)
		}
	}