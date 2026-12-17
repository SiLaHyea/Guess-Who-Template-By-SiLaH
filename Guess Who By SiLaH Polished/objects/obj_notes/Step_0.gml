if point_in_rectangle(mouse_x, mouse_y, bbox_left, bbox_top, bbox_right, bbox_bottom) and global.warning = 0
{
	image_blend = c_white
}
else
{

	image_blend = $7E22A3
}

if open = true and global.warning = 0
{
	if a = 1
	{
		keyboard_string = keyboardstringold
		a = 0
	}
	global.cardclikcable = 0
	targety = global.roomheight - height
	image_index = 1
	
	str = keyboard_string
	if keyboard_check_pressed(vk_enter)
	{
	    keyboard_string += "\n";
	}
}
else
{
	if a = 0
	{
		keyboardstringold = keyboard_string
		a = 1
	}
	draw_set_halign(fa_center)
	global.cardclikcable = 1
	targety = global.roomheight
	image_index = 0
}

y += (targety - y)*spd


board.x = x
board.y = y
board.image_xscale = image_xscale
board.image_yscale = image_yscale
board.depth = depth + 1
board.image_blend = $7E22A3