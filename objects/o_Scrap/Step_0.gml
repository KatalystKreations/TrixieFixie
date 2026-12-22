// Inherit the parent event
event_inherited();

with (oWall_Semi)
{
// If the platform is not activated	
	if (bbox_top >= other.bbox_bottom-1)
	{
		// Check if it's already in the collision list
			if (!array_contains(other.collision, id))
			{
				// If not in the list, add it to the list
				array_push(other.collision, id);
			}
	}
// If the platform is active
	else
	{
		// Remove self as collision
			var ind = array_get_index(other.collision, id);
		
			if (ind != -1)
			{
				array_delete(other.collision, ind, 1);
			}
	}
}
	
if !active 
move_towards_point(oPlayer.x, oPlayer.y-16                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  , 6)