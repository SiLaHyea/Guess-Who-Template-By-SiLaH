if scale < 0
{
	instance_destroy()
}
else
{
	my_front = instance_create_depth(x - image_xscale*(xsc - 1)/2, y, depth - 1, obj_scroll_wheel_front)
	with(my_front)
	{
		image_xscale = other.image_xscale*other.xsc
		image_yscale = other.scale
		image_alpha = 0.6
	}
}