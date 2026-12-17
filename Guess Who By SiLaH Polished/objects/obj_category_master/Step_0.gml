if global.cardclikcable = 1 and global.warning = 0
{
	if point_in_rectangle(mouse_x, mouse_y, bbox_left, bbox_top, bbox_right, bbox_bottom)
	{
		image_alpha = clickalpha
	}
	else
	{

		image_alpha = nonclickalpha
	}
}
else
{
	image_blend = $7E22A3
}

if randomopen = false
{
	targetx = mainx
}
else
{
	targetx = mainx + 250
}

x += (targetx - x)*spd