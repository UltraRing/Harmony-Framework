/// @description End script
	
	//Stop if player doesn't exist
	if(!instance_exists(obj_player)) exit;
	
	//Show collision
	if(layer_exists("CollisionTriggers")) layer_set_visible("CollisionTriggers", show_collision);
	for(var i = 0; i < array_length(global.col_tile); ++i)
	{
		if(layer_exists(global.col_tile[i])) 
		{
			switch(i)
			{
				case 2:
				case 3:
					layer_set_visible(global.col_tile[i], obj_player.plane == i-2 ? show_collision : false)
				break;
				default:
					layer_set_visible(global.col_tile[i], show_collision);
				break;
			}
		}
	}
	
	