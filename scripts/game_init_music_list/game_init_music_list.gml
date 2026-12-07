function game_init_music_list()
{
	global.music_list = [];
	global.music_map = ds_map_create();
	
	// Menu background music:
	music_add(MUSIC.TITLE, bgm_title_screen, 3.856);
	music_add(MUSIC.MAIN_MENU, bgm_main_menu);
	
	// Stage background music:
	music_add(MUSIC.TECHDEMO_TOWER, bgm_techdemo_tower, 0.000);
	music_add(MUSIC.ARBOREAL_AGATE1, bgm_arboreal_agate1);
	music_add(MUSIC.ARBOREAL_AGATE2, bgm_arboreal_agate2, 15.239);
	music_add(MUSIC.BONUS, bgm_bonus, 16.657, 92.33, true);
	music_add(MUSIC.BLUE_SPHERES, bgm_blue_spheres, 6.923);
	
	// General stage music:
	music_add(MUSIC.MINI_BOSS, bgm_mini_boss, 6.923);
	music_add(MUSIC.MAJOR_BOSS, bgm_major_boss);
	
	// Game jingles:
	music_add(MUSIC.GAME_OVER, j_game_over, 0.00, 0.00, false);
	music_add(MUSIC.INVINCIBLE, j_invincible, 0.00, 0.00, false);
	music_add(MUSIC.SPEEDSHOES, j_speedshoe, 0.00, 0.00, false);
	music_add(MUSIC.ACT_CLEAR, j_zone_complete, 0.00, 0.00, false);
	music_add(MUSIC.SUPER, j_super, 0.565);
	
	// Add music to debug menu list
	if(global.dev_mode)
	{
		global.music_names = [];
		var search_keys = ds_map_keys_to_array(global.music_map);
		for(var i = 0; i < ds_map_size(global.music_map); ++i)
		{
			var curr_mus = global.music_map[? search_keys[i]];
			global.music_names[i] = string_replace(string(search_keys[i]), "ref sound ", "");
		}
	}
}

	//Setup enum for music ID
	enum MUSIC 
	{
		TITLE,
		MAIN_MENU,
		ARBOREAL_AGATE1,
		ARBOREAL_AGATE2,
		TECHDEMO_TOWER,
		MINI_BOSS,
		MAJOR_BOSS,
		BONUS,
		BLUE_SPHERES,
		GAME_OVER,
		INVINCIBLE,
		SPEEDSHOES,
		ACT_CLEAR,
		SUPER
	}
