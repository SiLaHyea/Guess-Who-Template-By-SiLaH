if !(is_undefined(connect)) and nomouse = 0 and global.cardclikcable = 1 and global.warning = 0
{
	if point_in_rectangle(mouse_x, mouse_y, bbox_left, bbox_top, bbox_right, bbox_bottom)
	{
		var nm = connect.name
		var size = 1
		
		var xx = mouse_x - string_length(nm)*size/2 + 10
		var yy = mouse_y - 40
		var xsc = size/2 + string_length(nm)*size/4
		var ysc = size*0.75
		
		if xx - ((sprite_get_width(spr_mouse_follower) - 4)*xsc/2 + 2) < 0
		{
			xx = ((sprite_get_width(spr_mouse_follower) - 4)*xsc/2 + 2)
		}
		else if xx + ((sprite_get_width(spr_mouse_follower) - 4)*xsc/2 + 2) > global.roomwidth
		{
			xx = global.roomwidth - ((sprite_get_width(spr_mouse_follower) - 4)*xsc/2 + 2)
		}
		
		draw_sprite_ext(
	    spr_mouse_follower,
	    0,
	    xx,
	    yy,
	    xsc,
	    ysc,
	    0,
	    connect.image_blend,
	    1
		);
	
		draw_text(
		xx,
		yy - 20, 
		string(nm))
	}
}