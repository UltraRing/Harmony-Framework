//Bump when _game_calculate_height's algorithm or the cache JSON shape changes.
#macro COLLISION_CACHE_VERSION 0
#macro COLLISION_CACHE_KEY "‎‎HARMONY_FRAMEWORK"


function game_init_collision()
{
	// Initilize tile arrays
	global.tile_top = ds_map_create();
	global.tile_bottom = ds_map_create();
	global.tile_left = ds_map_create();
	global.tile_right = ds_map_create();
	
	var tiles_to_compile = [tex_tile_collision];
	game_calculate_heights(tiles_to_compile);
}


function game_calculate_heights(array){
	
	// Get the old sprite mask
	var oldMask = mask_index;
	
	for (var j = 0; j < array_length(array); ++j) 
	{
		// For debugging purposes
		var oldTime = current_time;
		
		var sprite = array[j]
		
		if (ds_map_exists(global.tile_top, sprite))
			continue;
        
		printf(sprite)
		// Get the tile count
		var tileW = floor(sprite_get_width(sprite) / 16);
		var tileH = floor(sprite_get_height(sprite) / 16);
		var tileCount = tileW * tileH;
        
        // Try the cache first, skip the bake if it's good
		if(_game_collision_cache_load(sprite, tileCount))
		{
			printf_ext("Collision {0} loaded from cache in {1} ms", [sprite_get_name(sprite), current_time - oldTime]);
			continue;
		}
        
		mask_index = sprite;
		
		ds_map_add(global.tile_top, sprite, [])
		ds_map_add(global.tile_bottom, sprite, [])
		ds_map_add(global.tile_left, sprite, [])
		ds_map_add(global.tile_right, sprite, [])
		
		for (var i=0; i < tileCount; ++i) 
			_game_calculate_height(sprite, i, tileW);
        
        _game_collision_cache_save(sprite, tileCount);
        
		printf("Collision index {1} height map baking took: {0} ms", current_time - oldTime, sprite);
	}
	// Restore it
	mask_index = oldMask;
}


function game_update_tile_sprites(){
	//UNUSED
	if !layer_exists(global.col_tile[0]){
		return	
	}
	
	for (var j = 0; j < array_length(global.col_tile); ++j) 
	{
		global.col_tile_sprite[j] = layer_tilemap_get_colmask(layer_tilemap_get_id(global.col_tile[j]))
	}
	
	game_calculate_heights(global.col_tile_sprite)
}


function _game_calculate_height(collision_index, tile_index, tile_width)
{
	var tileX = 16 * (tile_index % tile_width);
	var tileY = 16 * floor(tile_index / tile_width);
	
	array_push(global.tile_top[? collision_index],[])
	array_push(global.tile_bottom[? collision_index],[])
	array_push(global.tile_left[? collision_index],[])
	array_push(global.tile_right[? collision_index],[])
	
	for(var w = 0; w < 16; w++)
	{
		var pY = 16;
		while(!position_meeting(x + tileX + w, y + tileY + 16 - pY, self) && pY > 0)
		{
			pY--;
		}
		
		array_push(global.tile_top[? collision_index][tile_index],pY);
		
		pY = 16;
		while(!position_meeting(x + tileX + w, y + tileY + pY - 1, self) && pY > 0)
		{
			pY--;
		}
		
		array_push(global.tile_bottom[? collision_index][tile_index],pY);
		
		var pX = 16;
		while(!position_meeting(x + tileX + 16 - pX, y + tileY + w, self) && pX > 0)
		{
			pX--;
		}
		
		array_push(global.tile_left[? collision_index][tile_index],pX);
		
		// Right side of the collision
		pX = 16;
		while(!position_meeting(x + tileX + pX - 1, y + tileY + w, self) && pX > 0)
		{
			pX--;
		}
		
		array_push(global.tile_right[? collision_index][tile_index],pX);
		
	}
}


/// @description				     Tries to load a sprite's heightmaps from its cache file into the global.tile_* maps.
///								     Returns false (and leaves the maps untouched) if the cache is missing, stale, corrupt,
///								     fails to decrypt, or GAME_FORCE_COLLISION_REBAKE is set.
/// @param {Asset.GMSprite} _sprite
/// @param {Real} _tile_count		 Expected number of tiles in the sprite
/// @return {Bool}
function _game_collision_cache_load(_sprite, _tile_count)
{
	if(variable_global_exists("GAME_FORCE_COLLISION_REBAKE") && global.GAME_FORCE_COLLISION_REBAKE)
		return false;
	
	var _filename = "col_" + sprite_get_name(_sprite) + ".harmony";
    
	if(!file_exists(_filename))
		return false;
	
	var _json = undefined;
	var _buff = -1;
	
	try
	{
		_buff = buffer_load(_filename);
		cryptography_rc4(_buff, COLLISION_CACHE_KEY, 0, buffer_get_size(_buff));
		buffer_seek(_buff, buffer_seek_start, 0);
		_json = json_parse(buffer_read(_buff, buffer_string));
	}
	catch(_err)
	{
		_json = undefined;
		printf("collision cache: couldn't read/decrypt \"" + _filename + "\" (" + string(_err.message) + "), rebaking");
	}
	
	// Always clean up, even if something threw halfway through
	if(buffer_exists(_buff)) { buffer_delete(_buff); }
	
	if(!is_struct(_json))
		return false;
	
	//Anything missing, mismatched, or hashed differently means the art (or the file) moved on without us.
	var _required = ["version", "tile_count", "sprite_width", "sprite_height", "sprite_hash", "top", "bottom", "left", "right"];
	var _stale = false;
	
	for(var i=0; i < array_length(_required); i++)
	{
		if(!variable_struct_exists(_json, _required[i]))
		{
			_stale = true;
			break;
		}
	}
	
	if(!_stale)
	{
		_stale = _json.version != COLLISION_CACHE_VERSION
			|| _json.tile_count != _tile_count
			|| _json.sprite_width != sprite_get_width(_sprite)
			|| _json.sprite_height != sprite_get_height(_sprite)
			|| _json.sprite_hash != _game_sprite_hash(_sprite)
			|| !is_array(_json.top)    || array_length(_json.top)    != _tile_count
			|| !is_array(_json.bottom) || array_length(_json.bottom) != _tile_count
			|| !is_array(_json.left)   || array_length(_json.left)   != _tile_count
			|| !is_array(_json.right)  || array_length(_json.right)  != _tile_count;
	}
	
	if(_stale)
	{
		printf("collision cache: stale or tampered \"" + _filename + "\", rebaking");
		return false;
	}
	
	ds_map_add(global.tile_top, _sprite, _json.top);
	ds_map_add(global.tile_bottom, _sprite, _json.bottom);
	ds_map_add(global.tile_left, _sprite, _json.left);
	ds_map_add(global.tile_right, _sprite, _json.right);
	
	return true;
}


/// @description Writes a freshly baked sprite's heightmaps to its (encrypted) cache file.
///				 Expects the sprite to already be in the global.tile_* maps.
/// @param {Asset.GMSprite} _sprite
/// @param {Real} _tile_count
function _game_collision_cache_save(_sprite, _tile_count)
{
	var _data = {
		version: COLLISION_CACHE_VERSION,
		tile_count: _tile_count,
		sprite_width: sprite_get_width(_sprite),
		sprite_height: sprite_get_height(_sprite),
		sprite_hash: _game_sprite_hash(_sprite),
		top: global.tile_top[? _sprite],
		bottom: global.tile_bottom[? _sprite],
		left: global.tile_left[? _sprite],
		right: global.tile_right[? _sprite]
	};
	
	var _json_out = json_stringify(_data);
	var _buff_out = buffer_create(string_byte_length(_json_out) + 1, buffer_fixed, 1);
	buffer_write(_buff_out, buffer_string, _json_out);
	cryptography_rc4(_buff_out, COLLISION_CACHE_KEY, 0, buffer_get_size(_buff_out));
	buffer_save(_buff_out, "col_" + sprite_get_name(_sprite) + ".harmony");
	buffer_delete(_buff_out);
}


/// @description Hashes a sprite's frame-0 pixels (plus its mask bounds and origin, since the bake
///				 uses the collision mask) so we can tell when it changed even if its size didn't.
/// @param {Asset.GMSprite} _sprite
/// @return {String}
function _game_sprite_hash(_sprite)
{
	var _w = sprite_get_width(_sprite);
	var _h = sprite_get_height(_sprite);
	
	var _surf = surface_create(_w, _h);
	surface_set_target(_surf);
	draw_clear_alpha(c_black, 0);
	draw_sprite(_sprite, 0, 0, 0);
	surface_reset_target();
	
	var _buff = buffer_create(_w * _h * 4, buffer_fixed, 1);
	buffer_get_surface(_buff, _surf, 0);
	var _hash = buffer_sha1(_buff, 0, buffer_get_size(_buff));
	
	buffer_delete(_buff);
	surface_free(_surf);
	
	var _mask_sig = string(sprite_get_bbox_left(_sprite)) + "," + string(sprite_get_bbox_top(_sprite)) + ","
		+ string(sprite_get_bbox_right(_sprite)) + "," + string(sprite_get_bbox_bottom(_sprite)) + ","
		+ string(sprite_get_xoffset(_sprite)) + "," + string(sprite_get_yoffset(_sprite));
	
	return _hash + ":" + _mask_sig;
}


// ================================================
// SAVE ENCRYPTION
// ================================================

/// @description Encrypts or decrypts a buffer using RC4
/// @param {Buffer} _buffer Buffer to modify
/// @param {String} _key Encryption key
/// @param {Real} _offset Start offset
/// @param {Real} _length Number of bytes to process
function cryptography_rc4(_buffer, _key, _offset, _length)
{
    var _state = array_create(256);
    var _key_length = string_byte_length(_key);
    
    if(_key_length <= 0 || _length <= 0) return;
    
    //Initialize state
    for(var i=0; i < 256; ++i)
        _state[i] = i;
    
    //Scramble state
    var j = 0;
    
    for(var i=0; i < 256; ++i)
    {
        j = (j + _state[i] + string_byte_at(_key, (i mod _key_length) + 1)) mod 256;
        
        var _temp = _state[i];
        _state[i] = _state[j];
        _state[j] = _temp;
    }
    
    //Process buffer
    var i = 0;
    j = 0;
    
    buffer_seek(_buffer, buffer_seek_start, _offset);
    
    for(var _pos=_offset; _pos < _offset + _length; ++_pos)
    {
        i = (i + 1) mod 256;
        j = (j + _state[i]) mod 256;
        
        var _temp = _state[i];
        _state[i] = _state[j];
        _state[j] = _temp;
        
        var _value = buffer_peek(_buffer, _pos, buffer_u8);
        var _key_byte = _state[(_state[i] + _state[j]) mod 256];
        
        buffer_write(_buffer, buffer_u8, _key_byte ^ _value);
    }
}