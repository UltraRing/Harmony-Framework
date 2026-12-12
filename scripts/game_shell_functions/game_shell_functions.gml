function sh_instance_create(args)
{
    instance_create_depth(args[1], args[2], args[3], asset_get_index(args[4]))
}

function meta_instance_create()
{
    return 
    {
        description: "create an object",
        arguments: ["<x>", "<y>", "<depth>", "<object>"],
        suggestions: [mouseArgumentType.worldX, mouseArgumentType.worldY, [], []],
        argumentDescriptions: ["the X coordinate to create the object at", "the Y coordinate to create the object at", "the object's depth", "the object to create"]
    };
}


function sh_debug_add_instance(args)
{
	var asset_to_add = asset_get_index(args[1]);
	if(!array_contains(obj_dev.object_list, asset_to_add))
	debug_add_instance(asset_to_add);
	else
	return ("Object already in your list!!!")
}

function meta_debug_add_instance()
{
    return 
    {
        description: "add an object to debug",
        arguments: ["<instance>"],
        suggestions: [],
        argumentDescriptions: ["go on, add it in"]
    };
}


function sh_room_goto(args)
{
	var room_ = asset_get_index(args[1])
    if (asset_get_type(args[1]) != 3)
        return ("Can't find room " + string(args[1]));
    if (asset_get_type(args[1]) == 3)
    {
        fade_to_room(room_, 5);
    }
	
	printf(room_)
}

function meta_room_goto()
{
    return 
    {
        description: "allows you to go to another room",
        arguments: ["<room>"],
        suggestions: [global.roomlist],
        argumentDescriptions: ["set the target room"]
    };
}

function sh_suicide(args)
{
	if(instance_exists(obj_player))obj_player.knockout_type = 2; else return "There's no player to kill"
}

function sh_music_play(args)
{
	var sound = asset_get_index(args[1])
	if(is_numeric(args[1]))
		sound = global.music_map[args[1]]
		
	music_play(global.music_map[? sound][real(args[2])], 0);
}

function meta_music_play()
{
	 return 
    {
        description: "plays MUSIC",
        arguments: ["<music_id>", "[variant]"],
        suggestions: [global.music_names],
        argumentDescriptions: ["set the music","set the variant"]
    };
}

function sh_printd(args)
{
	
	printd(args[1], args[2])
}

function meta_printd()
{
    return 
    {
        description: "Print a message to the F7 Console",
        arguments: ["<message>","<dev_id>"],
        suggestions: [],
        argumentDescriptions: ["the message to print","where to print it to"]
    };
}

function sh_printr(args)
{
	
	var obj_to_rec = handle_parse("ref instance " + string(args[1]));
	var var_to_rec = string(args[2]);
	
	if(!instance_exists(obj_to_rec)) return "this instance is unavailable!"
	
	if(variable_instance_exists(obj_to_rec,var_to_rec))
	{
		printr(obj_to_rec, var_to_rec,real(args[3]));
	}
	else
	return "this variable is unavailable!";
}

function meta_printr()
{
    return 
    {
        description: "Record a variable to the F7 Console",
        arguments: ["<instance_id>","<variable>","dev_id"],
        suggestions: [mouseArgumentType.instanceIdStr, mouseArgumentType.instanceVar],
        argumentDescriptions: ["the instance to use","the variable to print","where to print it to"]
    };
}


function sh_printdel_r(args)
{
	var obj_to_rec = handle_parse("ref instance " + string(args[1]));
	if(instance_exists(obj_to_rec))
	printdel_r(obj_to_rec);
	else
	return "The instance is unavailable!";
}

function meta_printdel_r()
{
    return 
    {
        description: "Remove a recorded a variable to the F7 Console",
        arguments: ["<instance_id>"],
        suggestions: [],
        argumentDescriptions: ["the instance to remove"]
    };
}

function sh_printlist_r(args)
{
	var return_str = ""
	for(var i = 0; i < array_length(obj_dev.dev_record_keys); ++i)
	{
		return_str += string_replace(string(obj_dev.dev_record_keys[i]), "ref instance ", "") + " : " + obj_dev.dev_record[? obj_dev.dev_record_keys[i]][0] + "\n"
	}
	return return_str;
}

function meta_printlist_r()
{
    return 
    {
        description: "Show the data currently being recorded",
        arguments: [],
        suggestions: [],
        argumentDescriptions: []
    };
}

function sh_dev_msg_conf(args)
{
	var return_str = "";
	switch(args[1])
	{
		case "set":
			if(struct_exists(obj_dev.dev_msg_conf,args[2]))
			{
				var arg_translate = args[3]
				switch(string_upper(arg_translate))
				{
					case "TRUE":
						arg_translate = true;
					break;
					case "FALSE":
						arg_translate = false;
					break;
					default:
						arg_translate = real(args[3]);
					break;
				}
				obj_dev.dev_msg_conf[$ string(args[2])] = arg_translate;
				var curr_setting = obj_dev.dev_msg_conf[$ string(args[2])];
				var print_setting = is_bool(curr_setting) ? (curr_setting ? "TRUE" : "FALSE"): string(curr_setting)
				return_str = string(args[2]) + " : " + print_setting;
			}
			else
			return_str = "Not a real setting.";
			
		break;
		case "get":
			if(struct_exists(obj_dev.dev_msg_conf,args[2]))
			{
				var curr_setting = obj_dev.dev_msg_conf[$ string(args[2])];
				var print_setting = is_bool(curr_setting) ? (curr_setting ? "TRUE" : "FALSE"): string(curr_setting)
				return_str = string(args[2]) + " : " + print_setting;
			}
			else
			return_str = "Not a real setting.";
		break;
		default:
			return_str = "HEY! THAT'S NOT ALLOWED!";
		break;
	}
	
	return return_str;
}

function meta_dev_msg_conf()
{
    return 
    {
        description: "Change dev message settings",
        arguments: ["<set|get>", "<setting>", "[value]"],
        suggestions: [["set", "get"],struct_get_names(obj_dev.dev_msg_conf)],
        argumentDescriptions: ["Set or get the following...", "setting to change/view", "If changing, what value?"]
    };
}

function sh_getemeralds(args)
{
	return string(global.emeralds);
}

function meta_getemeralds()
{
    return 
    {
        description: "Show the emeralds currently collected",
        arguments: [],
        suggestions: [],
        argumentDescriptions: []
    };
}

function sh_setemeralds(args)
{
	var return_str = ""
	switch(string_upper(args[1]))
	{
		case "ALL":
			global.emeralds = [true,true,true,true,true,true,true];
		break;
		case "NONE":
			global.emeralds = [false,false,false,false,false,false,false];
		break;
		default:
			return_str = "No value was changed, "
		break;
	}
	return return_str + string(global.emeralds);
}

function meta_setemeralds()
{
    return 
    {
        description: "Set the emeralds currently collected",
        arguments: ["<amount>"],
        suggestions: [["ALL","NONE"]],
        argumentDescriptions: ["The amount of emeralds you want"]
    };
}

function sh_instance_find(args)
{
	var arg1 = asset_get_index(args[1]);
	var arg2 = real(args[2]);
	if(arg1 == -1)
		return "Object could not be found";
	if(!is_real(arg2))
		return "Number does not exist";
	
	
	var inst = instance_find(arg1,arg2);
	if(!variable_instance_exists(inst, "object_index"))
		return "instance does not currently exist within scope";
	
	var return_str = string_replace(string(inst), "ref instance ","") + " - " + string_replace(string(inst.object_index), "ref object ", "");
	return return_str;
}

function meta_instance_find(inst)
{
    return 
    {
        description: "Grab the instance ID of an object",
        arguments: ["<object>", "<number>"],
        suggestions: [global.object_index_str],
        argumentDescriptions: ["The object to find the nth instance of", "The number of instance to find."]
    };
}

function sh_instance_get_pos(args)
{
	var arg1 = handle_parse("ref instance " + string(args[1]));
	if(!variable_instance_exists(arg1, "x"))
		return "Instance has no X";
	if(!variable_instance_exists(arg1, "y"))
		return "Instance has no Y";
	
	return "X : " + string(arg1.x) + " / Y : " + string(arg1.y);
}

function meta_instance_get_pos(inst)
{
    return 
    {
        description: "Get the position of an instance",
        arguments: ["<instance_id>"],
        suggestions: [mouseArgumentType.instanceIdStr],
        argumentDescriptions: ["The instance to grab the pos of"]
    };
}

function sh_global(args)
{
	var arg2 = string_upper(string(args[2]));
	var arg1 = string(args[1]);
	
	if(!variable_instance_exists(global, arg1))
		return "Global variable out of scope";
		
	var return_str = "Executed successfully";
	switch(arg2)
	{
		case "SET":
			var arg3 = real(args[3]);
			variable_instance_set(global,arg1,arg3);
		break;
		case "GET":
			return_str = string(variable_instance_get(global,arg1));
		break;
		case "RUN":
			var arguments = json_parse(args[3]);
			return_str = string(script_execute_ext(variable_instance_get(global,arg1),arguments));
		break;
		default:
			return_str = "This is not a function, please use either set, get, or run"
		break;
	}
	
	return return_str;
}

function meta_global(inst)
{
    return 
    {
        description: "Get or set a global variable",
        arguments: ["<global variable>", "<get|set|run>", "[new value]"],
        suggestions: [global.init_vars, ["get", "set", "run"]],
        argumentDescriptions: ["The variable to see/modify", "What we will do with teh variable", "The value to change it to. *note : if running, use it as array []"]
    };
}