if point_in_rectangle(mouse_x, mouse_y, bbox_left, bbox_top, bbox_right, bbox_bottom)
{
	image_blend = c_white
}
else
{

	image_blend = $7E22A3
}

if no = 1
{
	txt = "No"
}
else
{
	txt = "Yes"
}