if global.cardclikcable = 1 and global.warning = 0
{
	with(instance_create_depth(global.roomwidth/2, global.roomheight/2 + 200, -100, obj_are_you_sure))
	{
		image_alpha = 0
		targety = global.roomheight/2
		targetx = global.roomwidth/2
		image_xscale = 10
		image_yscale = 10
	}
}