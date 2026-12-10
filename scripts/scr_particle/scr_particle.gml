
/// @desc Short hand for part_particles_burst.
/// @param {asset.gmparticlesystem} _particle Particle System Asset to burst.
/// @param {real} [_x]=x X coordinate.
/// @param {real} [_y]=y Y coordinate.
function particle(_particle, _x = x, _y = y){
	part_particles_burst(global.partSystMain, _x, _y, _particle)
}


/// @desc Shorthand for Streaming particles (goes in create event)
function particleStream(_particle, _x = x, _y = y){
	ps = part_system_create_layer("FX", false, _particle)
	part_system_position(ps, _x, _y);
	return ps
}

/// @desc Burst a particle asset across a rectangular area.
/// @param {asset.gmparticlesystem} _particle
/// @param {real} x1
/// @param {real} y1
/// @param {real} x2
/// @param {real} y2
function particleArea(_particle, x1, y1, x2, y2)
{
    // Create a temporary particle system on the FX layer
    var ps = part_system_create_layer("FX", false, _particle);

    // Create an emitter inside that system
    var em = part_emitter_create(ps);

    // Define the rectangular region
    part_emitter_region(ps, em,
        x1, x2,    // left, right
        y1, y2,    // top, bottom
        ps_shape_rectangle,
        ps_distr_linear);

    // Burst the particle asset across the region
    part_emitter_burst(ps, em, _particle, 1);

    // Clean up the system (optional)
    part_system_destroy(ps);
}



/// @desc Stream a particle asset across a rectangular area.
/// @param {asset.gmparticletype} _particle
/// @param {real} amount  Particles per step
/// @param {real} x1
/// @param {real} y1
/// @param {real} x2
/// @param {real} y2
function particleAreaStream(_particle, amount = 2, x1=bbox_left, y1=bbox_top, x2=bbox_right, y2=bbox_bottom)
{
	// Create a particle system on the FX layer
	var ps = part_system_create_layer("FX", false, _particle);
	
	// Get the FIRST particle type inside the system asset
    var ps_info = part_system_get_info(ps)
	var e = ps_info.emitters[0];
	var ptype = e.parttype.ind
	
	// Create an emitter inside that system
	var em = part_emitter_create(ps);
	

	//part_emitter_region(ps, em, x1, x2, y1, y2, e.shape, e.distribution);
	part_emitter_interval(ps, em, e.interval_min, e.interval_max, time_source_units_seconds);
	//part_emitter_stream(ps, em, ptype, e.number);
		
	// Define the rectangular region
	part_emitter_region(ps, em,
		x1, x2,    // left, right
		y1, y2,    // top, bottom
		ps_shape_rectangle,
		ps_distr_linear);
	
	
	// Start streaming the particle asset
	part_emitter_stream(ps, em, ptype, amount); 
	part_emitter_relative(ps, em, true)
	
	// Return system + emitter so I can clean it later
	return { system: ps, emitter: em, type: ptype};
}





function particleEmitterPause(ps, emit, type){
	part_emitter_stream(ps, emit, type, 0);
}


/**
 * This function sets an emitter to stream a specific type of particle every step.
 * @param {id.particlesystem} ps The particle system that the emitter is in.
 * @param {id.particleemitter} emit The index of the emitter to stream from.
 * @param {id.particletype} type The index (type) of the particles to be created.
 * @param {real} num 	The number of particles to create per step, or the density (i.e. percent coverage of the emitter region) with relative mode enabled (see part_emitter_relative)
 * @param {real} x1
 * @param {real} y1
 * @param {real} x2
 * @param {real} y2
*/
function particleEmitterResume(ps, emit, type, num, x1=bbox_left, y1=bbox_top, x2=bbox_right, y2=bbox_bottom){
	part_emitter_stream(ps, emit, type, num);
	// Define the rectangular region
	part_emitter_region(ps, emit,
		x1, x2,    // left, right
		y1, y2,    // top, bottom
		ps_shape_rectangle,
		ps_distr_linear);
}

function particleClean(_ps, em_ind = undefined, _destroySystem = false) {
	if em_ind != undefined
	part_emitter_destroy(_ps, em_ind);
	if _destroySystem || em_ind == undefined
	part_system_destroy(_ps);
}
