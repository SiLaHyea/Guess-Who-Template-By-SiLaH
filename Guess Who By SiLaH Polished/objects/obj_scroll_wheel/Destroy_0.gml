if variable_instance_exists(id, "my_front")
{
	if !(is_undefined(my_front))
	{
		if instance_exists(my_front)
		{
			instance_destroy(my_front)
		}
	}
}

plusx += (targetplusx - plusx)*spd
x = mainx + plusx