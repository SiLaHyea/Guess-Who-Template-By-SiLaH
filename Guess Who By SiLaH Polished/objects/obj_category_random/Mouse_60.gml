if instance_exists(obj_scroll_wheel)
{
	if targetplusy < 0
	{
		targetplusy += scrollspeed
	}
	else
	{
		plusy += scrollspeed
	}
	
	if targetplusy > 0
	{
		targetplusy = 0
	}
}