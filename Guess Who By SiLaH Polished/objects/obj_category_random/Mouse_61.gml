if instance_exists(obj_scroll_wheel)
{
	if (array_length(global.allcategories))*160 + mainy + targetplusy > ylimit
	{
		targetplusy -= scrollspeed
	}
	else
	{
		plusy -= scrollspeed
	}
	
	if targetplusy < targetyrangemin
	{
		targetplusy = targetyrangemin
	}
}