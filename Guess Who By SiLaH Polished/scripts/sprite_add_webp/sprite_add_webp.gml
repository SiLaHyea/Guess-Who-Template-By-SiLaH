function sprite_add_webp(_file_path, _xorig = 0, _yorig = 0) 
{
	if !(file_exists(_file_path)) 
	{
		return -1
	}
	
    //See if it's actually webp
	var _buf = buffer_load(_file_path)
	var _is_webp = false
    
	if (buffer_get_size(_buf) >= 12) 
	{
		var _riff = buffer_peek(_buf, 0, buffer_u32)	// riff
		var _webp = buffer_peek(_buf, 8, buffer_u32)	// webp
		if _riff = 0x46464952 and _webp = 0x50424557
		{
			_is_webp = true;
		}
	}
	buffer_delete(_buf);
	if _is_webp = false 
	{
		return sprite_add(_file_path, 1, false, false, _xorig, _yorig)
	}
	
	//Paths
	var _dir = filename_dir(_file_path) + "\\"
	var _name_no_ext = filename_change_ext(filename_name(_file_path), "")
	var _temp_png = _dir + _name_no_ext + "_temp_converted.png"
	var _final_png = _dir + _name_no_ext + ".png"
	
	if (file_exists(_temp_png)) file_delete(_temp_png)
	
	//Start dwebp.exe
	var _dwebp_path = working_directory + "dwebp.exe"
	var _args = "\"" + _file_path + "\" -o \"" + _temp_png + "\""
	
	execute_shell_simple(_dwebp_path, _args, "open", 0)
	
	var _timeout = current_time + 5000
	var _success = false
	var _last_size = -1
	var _stable_timer = 0
	
	while current_time < _timeout
	{
		if file_exists(_temp_png)
		{
			var _check_buf = buffer_load(_temp_png)
			var _size = buffer_get_size(_check_buf)
			buffer_delete(_check_buf)
			
			if _size > 0
			{
				if _size = _last_size
				{
					//Check if its over (it worked!)
					if current_time - _stable_timer >= 30
					{
						_success = true
						
						break;
					}
				} 
				else 
				{
					_last_size = _size
					_stable_timer = current_time
				}
			}
		}
	}

	if _success = false
	{
		return -1
	}

	//Delete the old picture
	if file_exists(_file_path) 
	{
		file_delete(_file_path)
	}
    
	//Rename
	while (!file_exists(_final_png) and current_time < _timeout)
	{
		file_rename(_temp_png, _final_png)
	}

	//Until it loads
	var _spr = -1
	while (_spr = -1 and current_time < _timeout)
	{
		_spr = sprite_add(_final_png, 1, false, false, _xorig, _yorig)
	}
	
	return _spr;
}
