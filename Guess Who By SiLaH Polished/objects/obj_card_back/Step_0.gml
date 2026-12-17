image_alpha = connect.image_alpha
x = connect.x
y = connect.y
image_blend = connect.image_blend

if !(is_undefined(connect)) and nomouse = 0 and global.cardclikcable = 1 and global.warning = 0
{	
	
	if connect.open = true
	{
		connect.image_blend = c_white
	}
	else
	{
		connect.image_blend = $1F0B3A
	}
	
	if connect.open = true
	{
		if point_in_rectangle(mouse_x, mouse_y, bbox_left, bbox_top, bbox_right, bbox_bottom)
		{
			connect.image_blend = $896BB2
			connect.plusy = -10
		}
		else
		{
			connect.image_blend = c_white
			connect.plusy = 0
		}
	}
	else
	{
		connect.plusy = 0
	}
}