function sort_together(main, otherr) 
{
	var length = array_length(main);
	var array = array_create(length);
	
	for (var i = 0; i < length; i++) 
	{
	    array[i] = 
		{
			a: main[i], b: otherr[i]
		}
	}
	
	array_sort
	(
		array, function(xx, yy) 
		{
			if (xx.a < yy.a) return -1
			if (xx.a > yy.a) return 1
			return 0
		}
	)
	
	for (var i = 0; i < length; i++)
	{
		main[i] = array[i].a
		otherr[i] = array[i].b
	}
}