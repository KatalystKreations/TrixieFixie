event_inherited()
curve_create()

//Movement
	moveDir = 0;
	moveSpd[0] = 3.25;
	moveSpd[1] = 4.25;
	moveSpd[2] = 2.5;	//crawlspd
	moveSpd[3] = 7.5;	//slideboost spd
	moveSpd[4] = 7.5;	//dash boost spd
	xspd = 0;
	yspd = 0;
	runType = 0;
	xmoving = false;
	acceleration = .2	//the lower the slower
	deceleration = .2 	//the lower the slower
	face = 1;
	cutSpd = function(_xspd = true, _yspd = true){
		if _xspd
		xspd = 0;
		if _yspd 
		yspd = 0;
	}
	//sliding
		is_sliding = false;
		slideTimer = 0;
		slideTime = aSecond*2;
		slideDeceleration = .025;
		slideBoost = 7;
		slideBoosted = false;
		slideBoostTimer = 0;
		slideBoostTime = aSecond;
	//crouching
		crouching = false;
		crawling = false;
		head_clear = !place_meeting(x, y-sprite_get_height(sPlayer1Idle_weapon), oWall); 
	// Dash
		can_dash = true;
		dashTime = 20;
		dashTimer = 0;
		dashCooldownMax = 15;
		dashCooldown = 0;
		dash_height = 0
		dustDistance = 0;
	// Swinging
		pivot_point = noone;
	
	//Jumping
		regGrav = .35;
		jumpGrav = .40;
		grav = regGrav;
		maxGravSpd = 10;
		jspd = -5;
		dustLand = true;
		jumped = false;
		//Jump Time
			jumpTimer = 0;
			jumpTime = 10
		//coyote time
			coyoteTimer = 0;
			coyoteTime = 10;
		//jump buffering
			jumpBufferTimer = 0;
			jumpBufferTime = 5;
	
	
	
	
	
	
	
	
	
	//Zipline
		zip_tilt = -5;            // Angle in degrees above horizontal (0 = flat, 45 = steep)
		zip_max_dist = 20*aBLOCK;       // Max range in pixels
		zip_spd = 6;             // Travel speed along the line
		
		zip_start_x = 0;
		zip_start_y = 0;
		zip_end_x = 0;
		zip_end_y = 0;
		zip_angle = 0;
		


// Collsions
	col_tiles = layer_tilemap_get_id("MainTiles");
	collision = [oWall, col_tiles, o_machine_chassis];
	//wall jumping / wall sliding
		on_wall = false;
		wall_x_jump_spd = 7;
		wall_y_jump_spd = -6.5;
		wall_slide_spd_max = 2; 	//the lower the slower
		wall_jump_delay = 0;
		wall_jump_delay_max = 15; 	//how long in frames you cant control direction after wall jumping
		wall_dust = 0;
		side = bbox_right
		//Ledge Grabbing
			grabbing_ledge = false;


//health
	hp_max = oGame.hp_max
	hp = oGame.hp
	hp_danger_zone = hp_max * .30;

//hit 
	hit = false;
	hit_flash = false;
	hit_flashTimer = 0;
	hit_flashTime = 10;
	
	equipped_ability = method(oPlayer, oGame.equipped_ability)



//snd stuff
	//footsteps
		footstep_snd = 0; 			//constantly go up to alternate snds
		footstep_cooldown = 0; 		//prevent snd from playing mulitple times too fast
		footstep_cooldown_max = 10; 	
	//slides snds
		slidesnd = undefined;
		slidesnd_cooldown = 0;
		slidesnd_cooldown_max = aSecond * .5;

//sprite stuff
	spr_idle 		= sPlayer1Idle_weapon
	spr_run  		= sPlayer1Run_weapon
	spr_turn 		= sPlayer1Turn_weapon
	spr_jump 		= sPlayer1Jump_weapon
	spr_jump_trans 	= sPlayer1JumpTrans_weapon
	spr_fall 		= sPlayer1Fall_weapon
	spr_crouch 		= sPlayer1Crouch_weapon
	spr_crawl 		= sPlayer1Crawl_weapon
	spr_slide 		= sPlayer1Crouch_weapon
	spr_wallslide 	= sPlayer1WallSlide_weapon
	spr_ledgegrab 	= sPlayer1LedgeGrab
	spr_dashFlip  	= sPlayer1Flip_weapon
	spr_dashAir   	= sPlayer1Crawl_weapon
	spr_deadGround	= sPlayer1Dead_weapon
	spr_deadAir		= sPlayer1DeadAir_weapon

	current_sprite = sprite_index;

	image_index_previous = 0;
	sha_add = 0.2
	uni_add = shader_get_uniform(shd_Flash, "add")	



//spawnpoint
	global.spawn_x = x;
	global.spawn_y = y;
// Reset Some Variables //
function reset_variables_and_timers() {
	//Sliding
		is_sliding = false;
		slideTimer = 0;
		slideBoostTimer = 0
	// Crouching || Crawling
		crouching = false;
		crawling = false;
	// On Wall 	
		wall_jump_delay = 0
		if (slidesnd != undefined) { audio_stop_sound(slidesnd)} //Stop Slide sound
	// Dashing	
		dashTimer = 0
		dashCooldown = dashCooldownMax;
		can_dash = true;
	// Swinging
		if (!exists(pivot_point)) {
		pivot_point = noone;
		}
}



 rightKey 	= keyboard_check( ord("D") );
 leftKey 	= keyboard_check( ord("A") );
 downKey 	= keyboard_check( ord("S") );
 downKeyPressed = keyboard_check_pressed( ord("S") );
 upKey 		= keyboard_check( ord("W") );
 jumpKeyPressed = keyboard_check_pressed( ord("W") );
 runKey 	= keyboard_check(vk_lshift);
 grounded 	= place_meeting( x, y+1, oWall);

//State Cutscene
stateCutscene = function(){
	if (!exists(oCutscene) && !exists(o_machine_builder)) {
		state_to(stateFree)
	}
	cutSpd()
}
//State Machine Building
stateBuilding = function(){
	if (!exists(o_machine_builder)) {
		state_to(stateFree)
	}
}

//State Free
stateFree = function()
{
	is_sliding = false;
	slideTimer = 0;

	#region // Spawn chassis
	var _btn_to_pressed 	= ord("F");
	var _btn_pressed 		= keyboard_check_pressed(_btn_to_pressed) || lbBtn_pressed;
	if (_btn_pressed) {
		var _build_x = x + face * 64;
		var _build_y = y - 32;

		// Check if a chassis is already in the way
		var _existing = instance_place(_build_x, _build_y, o_machine_chassis);

		var _editing_machine = instance_exists(_existing);
		state_to(stateBuilding);

		if (_editing_machine) {
			// EDIT MODE: Spawn the builder directly on top of the existing chassis
			var _builder = instance_create_layer(_existing.x, _existing.y, "Instances", o_machine_builder);
			_builder.target_chassis = _existing;

			var _original_scrap_value = _existing.scraps_amount;
			for (var i = 0; i < array_length(_existing.spawned_parts); i++) {
				var _part_instance = _existing.spawned_parts[i];
				if (instance_exists(_part_instance)) {
					_original_scrap_value += _part_instance.scraps_amount;
				}
			}
			_builder.original_scrap_value = _original_scrap_value;

			array_copy(_builder.slots, 0, _existing.slots, 0, 4);
			array_copy(_builder.original_slots, 0, _existing.slots, 0, 4);

			// Clear out the live parts & pause the chassis while editing
			with (_existing) event_user(1);
		} else {
			// NEW BUILD MODE: Spawn a fresh builder as normal
			instance_create_layer(_build_x, _build_y, "Instances", o_machine_builder).face = face;
		}
	}
	
	#endregion
	
	
	
	
	#region //X Movement 
		//timers
			dashCooldown = max(0, dashCooldown-1)
			slideBoostTimer = max(slideBoostTimer-1, 0)
			slideTimer = max(slideTimer-1, 0);
			wall_jump_delay = max(wall_jump_delay-1, 0)
		if (slideBoostTimer && !slideBoosted) {slideBoosted = true; xspd *= 1.4}
			
		// Slide -Fixme
		if (downKeyPressed 
			&& grounded 
			&& !is_sliding
			&& abs(xspd)>moveSpd[0]-1 // more than base speed
		) 
		{
			slideTimer = slideTime
			state = stateSlide;
		}
		// Dash
		if ((keyboard_check_pressed(vk_space) || yBtnPressed) && can_dash) {
			if (dashCooldown <= 0) {
				dashCooldown = dashCooldownMax;
				dashTimer = grounded ? dashTime*2 : dashTime;
				can_dash = false;
				state = stateDash;
			}
		}
		// Run
		if (wall_jump_delay == 0 
			&& !is_sliding 
			&& !slideBoostTimer 
			&& !oGame.alarm[0] // Death Fade
		) 
		{
			// Switch sprint speed
				runType = runKey;
			// Slide boosting
				if (slideBoostTimer > 0){ runType = 3 }
			// Crouch
				if (downKey 
				&& grounded 
				&& (abs(xspd) < moveSpd[0]-2) // less than base speed
				) 
				{
					xspd = 0; 
					yspd = 0;
					state = stateCrouch;
				}
			//Acceleration
				if (moveDir != 0) {xspd += moveDir*(acceleration*3)}
			//Deceleration
				decelerate()
			//Run Cap
				var targetSpd = clamp(xspd, -moveSpd[runType], moveSpd[runType]);
				xspd = lerp(xspd, targetSpd, 0.2); // 0.2 is the easing factor
		}
		
	
		
	#endregion
	
	#region //Y Movement
		
		#region //Jumping
				//landing dust and sound
					if (!grounded) 
					{
						dustLand = false;
						slideTimer = 0
						
					}
					if (grounded && !dustLand)
					{
						dustLand = true;
						var landDust = instance_create_layer(x, y, "FX", oDustLand);
						//jump land snd
							audio_play_sound(snd_jump_land, 1, false, 1, 0, random_range(0.9, 1.8))
					}
				//reset jump when on ground
					if (grounded)
					{
						coyoteTimer = coyoteTime
						jumped = false;
					}	
					else coyoteTimer--
				
				//allow jump with lenience (jumpkey and onground)
					if (jumpBufferTimer && coyoteTimer && !oGame.alarm[0])
					{
						jumpTimer = jumpTime;
						
						if (slideBoostTimer) {yspd = jspd-(slideBoost/2)}
						coyoteTimer = 0
						jumpBufferTimer = 0
						
						if (!jumped)
						{
							jumped = true;
							//dust fx
								dustLand = false;
								var jDust = instance_create_layer(x, y, "FX", oDustJump);
								jDust.image_xscale = 1.5;
								jDust.image_yscale = 1.5;
							//jump snd
							audio_play_sound(snd_jump_up, 1, false, 1, 0, random_range(0.9, 1.8))
						}
					}
					if (jumpTimer) {
							yspd = jspd;
							jumpTimer--
						}
		#endregion
				
			
			
			// Wall detection
				 on_wall_left  = place_meeting(x - 1, y, collision);
				 on_wall_right = place_meeting(x + 1, y, collision);
				 on_wall = on_wall_left || on_wall_right;
				// Wall slide state
					if (on_wall && !grounded) { 
						state = stateOnWall 
					}
	#endregion
		
		
	#region Swinging
		
		var can_swing = distance_to_object(oRobot_Hooker) <= aBLOCK /2
		
		if (mouse_check_button(mb_right) || rtBtn) {
			if (can_swing) {
				pivot_point = instance_nearest(x, y, oRobot_Hooker);
				state = stateSwinging
			}
		}
		
		
	#endregion
	
	#region Combat
			var _h = noone;
		if (mouse_check_button_pressed(mb_left) || rtBtn_pressed) {
			_h = noone;
			var
			_x = 23.60, 
			_y = -23.80, 
			_xs = 2.20, 
			_ys = 2.97, 
			_frames = 1,
			_hit_stop_frames = 1
			
			if (rightKey || leftKey) {
				_x = 29.80
				_y = -27.60
				_xs = 2.60
				_ys = 2.07
				_frames = 5 
				_hit_stop_frames = 0
			}
			if (upKey) {
				_x = -1.20
				_y = -55.20
				_xs = 2.72
				_ys = 1.65
				_frames = 10 
			}
			if (downKey) {
				_x = -1.20 
				_y = 32.60 
				_xs = 2.72 
				_ys = -3.95 
				_frames = 4 
				_hit_stop_frames = 3
			}
			
			
			_h = spawn_hitbox(
				_x,  _y, 
				damage, 
				_frames, 
				_xs, _ys
			)
			_h.hit_stop_frames = _hit_stop_frames
			
			
			
			
			 
		}	
	
	#endregion
		
	#region Jump Pads
		var _spring = instance_place(x, y + 1, oJumpPad);
		if (_spring == noone) _spring = instance_place(x + sign(xspd), y, oJumpPad);
		
		if (_spring != noone && _spring.cooldown <= 0) {
			// 1. Calculate total incoming speed (magnitude of the velocity vector)
			var _incoming_spd = point_distance(0, 0, xspd, yspd);
			
			// 2. Apply multiplier and enforce min/max limits
			var _final_spd = clamp(_incoming_spd * _spring.momentum_mult, _spring.min_launch_spd, _spring.max_launch_spd);
			
			// 3. Convert speed + angle into new xspd and yspd
			xspd = lengthdir_x(_final_spd, _spring.launch_angle);
			yspd = lengthdir_y(_final_spd, _spring.launch_angle);
			
			// 4. Trigger cooldown and switch player state
			_spring.cooldown = 10;
			state_to(stateLaunch);
		}
		
	#endregion
	
	#region Movement
		#region Add Movement to variables
			// Handle Gravity	
				getGrav(grav, maxGravSpd);
			// Handle Collisions
				getCollisions(1, 1, 1, 
					function(){
						slideTimer = 0;
						slideBoostTimer = 0
					},
					-1,
					function (){
						can_dash = true;
					}
				);
		#endregion
		#region  Apply to Position
			x += xspd;
			y += yspd;
		#endregion
	#endregion
	
return "Free";
	
}

//State Slide
stateSlide = function()
{
#region //Sliding and Crouching
	
	slideBoosted = false;
	slideTimer--
	is_sliding = true;
	//Deceleration
		if (abs(xspd) > 0) {xspd -= (sign(xspd)*slideDeceleration)}
	//check if jumped during slide
		if (jumpBufferTimer && coyoteTimer && !oGame.alarm[0])
		{
			slideTimer = 0;
			slideBoostTimer = slideBoostTime; 
			state = stateFree 	//back to free state
		}

	if (slideTimer <= 0 || (moveDir != sign(xspd) && moveDir != 0)) {
		is_sliding = false;
		state = stateFree 	//back to free state
	}
	
	#region Movement
		#region Add Movement to variables
			// Handle Gravity	
				getGrav(grav, maxGravSpd);
			// Handle Collisions
				getCollisions(1, 1, 1, function(){
					slideTimer = 0;
					slideBoostTimer = 0}
				);
		#endregion
		#region  Apply to Position
			x += xspd;
			y += yspd;
		#endregion
	#endregion

#endregion
return "Slide";
}

//State Crouch
stateCrouch = function()
{
	crouching = true
	if (moveDir != 0) { state = stateCrawl } 	//crawling state
	if (!downKey || !grounded || abs(xspd) > moveSpd[0]-2 && head_clear)
	{
		crouching = false;
		state = stateFree;	//back to free state
	}
	#region Movement
		#region Add Movement to variables
			// Handle Gravity	
				getGrav(grav, maxGravSpd);
			// Handle Collisions
				getCollisions(1, 1, 1, function(){
					slideTimer = 0;
					slideBoostTimer = 0}
				);
		#endregion
		#region  Apply to Position
			x += xspd;
			y += yspd;
		#endregion
	#endregion
return "Crouch";
}

//State Crawl
stateCrawl = function()
{
	crawling = true;
	runType = 2; xspd = clamp(xspd, -moveSpd[2], moveSpd[2])
	//conditions for switching states
		if (!crouching && head_clear) { crawling = false; state = stateFree }									//back to free state
		if (!downKey && head_clear) { crawling = false; crouching = false; state = stateFree }		//back to free state
		if (crouching && moveDir == 0) { crawling = false;  cutSpd(); state = stateCrouch }						//back to crouch state

	if (moveDir != 0) {xspd += moveDir*(acceleration*3)}	 					//Acceleration
	if (abs(xspd) > 0 && moveDir == 0) {xspd -= (sign(xspd)*deceleration)}	//Deceleration
	if (!moveDir && abs(xspd) < deceleration) {xspd = 0} 					//Come to a complete stop when super slow
	xspd = clamp(xspd, -moveSpd[runType], moveSpd[runType]) 					//Run Cap
	
	#region Movement
		#region Add Movement to variables
			// Handle Gravity	
				getGrav(grav, maxGravSpd);
			// Handle Collisions
				getCollisions(1, 1, 1, function(){
					slideTimer = 0;
					slideBoostTimer = 0}
				);
		#endregion
		#region  Apply to Position
			x += xspd;
			y += yspd;
		#endregion
	#endregion
	
	return "Crawl";
}

//State On Wall
stateOnWall = function()
{
	#region //Wall Stuff
	side = bbox_right
	//Wall Slide	
		//detect which walls
			 on_wall_left  = place_meeting(x - 1, y, collision);
			 on_wall_right = place_meeting(x + 1, y, collision);
			 on_wall = on_wall_left || on_wall_right;
		if (on_wall && !grounded && yspd > 0)
		{
			if (downKey) yspd = min(yspd, wall_slide_spd_max+2); 	//  fall
			else yspd = min(yspd, wall_slide_spd_max); 				// Slow fall
			//face properly
				if (on_wall_left)  face = -1;
				if (on_wall_right) face = 1;
			//Wall Slide Sound
				if (!slidesnd_cooldown)
				{
					slidesnd = audio_play_sound(snd_Slide, 1, false)
					slidesnd_cooldown = slidesnd_cooldown_max
				} else 	slidesnd_cooldown--
				
			//get coords based on which wall the player is on
				side = bbox_right;
				if (on_wall_left)  {side = bbox_left}
		}
				
				if (!on_wall || grounded || yspd < 0 || moveDir != face) 
				{
					if (slidesnd != undefined) { audio_stop_sound(slidesnd)} //Stop Slide sound
					state = stateFree 	//back to free state
				}
		
	// Wall jump
		if (jumpBufferTimer && on_wall && !grounded) 
		{
		    yspd = wall_y_jump_spd;
		    if (on_wall_left)  
			{
				xspd =  wall_x_jump_spd;
				face = 1;
			}
		    if (on_wall_right) 
			{
				xspd = -wall_x_jump_spd;
				face = -1;
			}
			wall_jump_delay = wall_jump_delay_max
			//jump snd
				audio_play_sound(snd_jump_up, 1, false, 1, 0, random_range(1.5, 2.2))
			state = stateFree; 	//back to free state
		}
	#endregion
	
	#region Movement
		#region Add Movement to variables
			// Handle Gravity	
				getGrav(grav, maxGravSpd);
			// Handle Collisions
				getCollisions(1, 1, 1, function(){
					slideTimer = 0;
					slideBoostTimer = 0}
				);
		#endregion
		#region  Apply to Position
			x += xspd;
			y += yspd;
		#endregion
	#endregion
return "WallSlide";
}

// State Dash
stateDash = function()
{
	if ((moveDir != sign(xspd) && moveDir != 0)) {
		dashTimer = 0
		dashCooldown = dashCooldownMax;
		state = stateFree
	}
	
	if (dashTimer) {
		// Upon Entering Dash State
		if dashTimer == dashTime{
			// Calculate spd
			moveSpd[4] = max(abs(xspd), moveSpd[3]);
		}
		dashTimer--
		xspd = face * moveSpd[4]
		yspd = 0;
		// DASH FX //
		dash_fx(6)
			
		
	}else {
		dashCooldown = dashCooldownMax;
		state = stateFree;
	}
	if (jumpKeyPressed) {
		dashTimer = 0
		dashCooldown = dashCooldownMax;
		state = stateFree;
		if onGround particle(psJumpDust)
		slideBoostTimer = slideBoostTime; 
	}
	
	#region Movement
		#region Add Movement to variables
			// Handle Collisions
				getCollisions(1, 1, 1, function(){
					slideTimer = 0;
					slideBoostTimer = 0;
					dashTimer = 0;
					}
				);
		#endregion
		#region  Apply to Position
			x += xspd;
		#endregion
	#endregion
	
	return "Dash"
}

stateSwinging = function(){
	if (!exists(pivot_point)) {
		state_to(stateFree);
		return;
	}
	x = pivot_point.x
	y = pivot_point.y + (sprite_get_height(sPlayer1Swing_weapon) * 1.4)
	with (pivot_point) {
		if (!is_grabbed) {
			is_grabbed = true;
			can_float = false;
			xspd = other.xspd
		}
	}
	
	if (!(mouse_check_button(mb_right) || rtBtn) ) {
		pivot_point.can_float = true;
		pivot_point.is_grabbed = false;
		pivot_point = noone;

		state = stateFree
		xspd += moveSpd[1]*moveDir
		yspd = jspd*1.5
	}
	#region Movement
		#region Add Movement to variables
			// Handle Gravity	
				//getGrav(grav, maxGravSpd);
			// Handle Collisions
				getCollisions(1, 1, 1, 
					function(){
						slideTimer = 0;
						slideBoostTimer = 0
					},
					-1,
					function (){
						can_dash = true;
					}
				);
		#endregion
		#region  Apply to Position
			x += xspd;
			y += yspd;
		#endregion
	#endregion
	
	
}

//State Launch
stateLaunch = function(){
	// Inside your PlayerState.SPRING 
	
	// Allow subtle mid-air steering without erasing launch speed
	var _air_accel = 0.25;
	xspd += moveDir * _air_accel;
	
	
	// Exit the spring state once the player starts falling or touches the ground
	if (yspd >= 0 || place_meeting(x, y + 1, collision)) {
	    state_to(stateFree);
	}
	
	#region Movement
		#region Add Movement to variables
			// Handle Gravity	
				getGrav(grav, maxGravSpd);
			// Handle Collisions
				getCollisions(1, 1, 1, 
					function(){
						slideTimer = 0;
						slideBoostTimer = 0
					},
					-1,
					function (){
						can_dash = true;
					}
				);
		#endregion
		#region  Apply to Position
			x += xspd;
			y += yspd;
		#endregion
	#endregion
}

// State ZipLine
stateZipline = function(){
	// Inside your PlayerState.ZIPLINE switch case
	xspd = lengthdir_x(zip_spd, zip_angle);
	yspd = lengthdir_y(zip_spd, zip_angle);
	
	// Check if close to the anchor point or about to hit a wall
	var _dist_left = point_distance(x, bbox_top, zip_end_x, zip_end_y);
	
	if (_dist_left <= zip_spd || place_meeting(x + xspd, y + yspd, collision)) {
	    // Reached the end: stop cleanly or give a small pop
	    xspd = 0;
	    yspd = -2; 
	    state_to(stateFree);
	} 
	else if (jumpKeyPressed) {
	    // Jump off mid-zip: keep horizontal momentum and add jump speed
	    yspd = jspd;
	    state_to(stateFree);
	}
	
	#region Movement
		#region Add Movement to variables
			// Handle Gravity	
				getGrav(grav, maxGravSpd);
			// Handle Collisions
				getCollisions(1, 1, 1, 
					function(){
						slideTimer = 0;
						slideBoostTimer = 0
					},
					-1,
					function (){
						can_dash = true;
					}
				);
		#endregion
		#region  Apply to Position
			x += xspd;
			y += yspd;
		#endregion
	#endregion
}

// State Dead
stateDead = function(){
	if (hp > 0) {
		state = stateFree;
	}
	#region Movement
		#region Add Movement to variables
			decelerate()
			getGrav(grav, maxGravSpd); 
			// Handle Collisions
				getCollisions(1, 1, 1, function(){
					slideTimer = 0;
					slideBoostTimer = 0;
					dashTimer = 0;
					}
				);
		#endregion
		#region  Apply to Position
			x += xspd; 
			y += yspd; 
		#endregion
	#endregion
}




state = stateFree;





