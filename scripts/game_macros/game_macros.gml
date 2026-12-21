function game_macros()
{
	// Developer mode macro
	#macro DEVMODE (os_get_config() == "Dev")
	
	// Easy to access global variable macros
	#macro WINDOW_WIDTH global.window_width
	#macro WINDOW_HEIGHT global.window_height
	#macro FRAME_TIMER global.object_timer
		
	// Culling region size
	#macro CULL_REGION_W 128
	#macro CULL_REGION_H 128
	
	// Culling delete instance and queue
	#macro CULL_INSTANCE_DESTROY culling_struct.query_deletion
	
	// Culling region offsets for moving platforms
	#macro PLATFORM_CULL_W 32
	#macro PLATFORM_CULL_H 32
	
	// Macros for camera position and sides (All viewports)
	#macro CAMERA_VIEW_X camera_get_view_x(view_camera[view_current])
	#macro CAMERA_VIEW_Y camera_get_view_y(view_camera[view_current])
	#macro CAMERA_VIEW_W camera_get_view_width(view_camera[view_current])
	#macro CAMERA_VIEW_H camera_get_view_height(view_camera[view_current])
	
	// Macro to configure the axis' deadzone
	#macro GAMEPAD_AXIS_DEADZONE 0.5
	
	// Macros used for the collision caching
	#macro COLLISION_CACHE_VERSION 0
	#macro COLLISION_CACHE_KEY "‎‎HARMONY_FRAMEWORK"
	
	// Macros used for the entrance of the bonus stage
	#macro MIN_BONUS_STAGE 30
	#macro MAX_STAR_TIMER 512 // For Mania-like behavior, set it to 600.
	
	// Camera macros
	#macro CAM_NULL -1
	#macro CAM_NORMAL 0
	#macro CAM_RETURN 1
	#macro CAM_RETURN_KNUCKLES 2
}