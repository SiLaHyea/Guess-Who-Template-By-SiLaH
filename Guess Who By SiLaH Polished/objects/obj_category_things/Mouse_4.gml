x -= 20

if txt = "Copy"
{
	audio_play_sound(snd_buttonon, 0, 0)
	clipboard_set_text(global.seed)
}
else if txt = "Paste"
{
	audio_play_sound(snd_buttonon, 0, 0)
	obj_seed.cl1 = irandom(255)
	obj_seed.cl2 = irandom(255)
	obj_seed.cl3 = irandom(255)
	if clipboard_get_text() != ""
	{
		global.seed = clipboard_get_text()
	}
}
else if txt = "Delete"
{
	audio_play_sound(snd_buttonon2, 0, 0)
	global.seed = ""
}
else if txt = "Generate"
{
	audio_play_sound(snd_buttonon, 0, 0)
	obj_seed.cl1 = irandom(255)
	obj_seed.cl2 = irandom(255)
	obj_seed.cl3 = irandom(255)
	
	global.seed = ""
	
	//seed oluştur
	var maximum = 0
	var hi = 0
	repeat(array_length(global.allcategories))
	{
		var lngth = array_length(global.allcategories[hi][0])
		if lngth > maximum
		{
			maximum = lngth
		}
		hi += 1
	}
	
	var hwmny = maximum
	
	randomise()
	
	var ourarray = []
	for (var i = 0; i < hwmny; i++)
	{
		array_push(ourarray, i)
	}
		
	var yo = []
	for (var i = 0; i < array_length(global.allcategories); i++)
	{
		yo[i] = array_create(array_length(global.allcategories[i][0]))
		array_copy(yo[i], 0, global.allcategories[i][0], 0, array_length(global.allcategories[i][0]))
		array_shuffle(yo[i])
	}
	for (var i = 0; i < hwmny; i++)
	{
		var ctgry = irandom(array_length(global.allcategories) - 1)
		while array_length(yo[ctgry]) <= i
		{
			var numberarray = []
			for (var n = 0; n < array_length(yo); n++)
			{
				array_push(numberarray, n)
			}
			array_delete(numberarray, ctgry, 1)
			ctgry = numberarray[irandom(array_length(numberarray) - 1)]
		}
		
		var nmbr = array_get_index(global.allcategories[ctgry][0], yo[ctgry][i])
		
		global.seed += string(ctgry)
		global.seed += ":"
		global.seed += string(nmbr)
		global.seed += "/"
			
	}
}
else if txt = "Play"
{
	// seed oku
	var p = 1
	var str = ""
	var arrc = []
	var arrn = []
	repeat(string_length(global.seed))
	{
		if string_char_at(global.seed, p) != ":" and string_char_at(global.seed, p) != "/"
		{
			str += string_char_at(global.seed, p)
		}
		if string_char_at(global.seed, p) = ":"
		{
			array_push(arrc, real(str))
			str = ""
		}
		else if string_char_at(global.seed, p) = "/"
		{
			array_push(arrn, real(str))
			str = ""
		}
		p += 1
	}
	
	//seed'i ata
	global.randomcardssprites = []
	global.randomcardsnames = []
	
	p = 0
	repeat(array_length(arrc))
	{
		var catnumber = arrc[p]
		var innumber = arrn[p]
		array_push(global.randomcardssprites, global.allcategories[catnumber][0][innumber])
		array_push(global.randomcardsnames, global.allcategories[catnumber][1][innumber])
		p += 1
	}
	
	global.card = [global.randomcardssprites, global.randomcardsnames]
	
	//odaya geç
	var width = global.cardwidth
	var size = global.cardsize
	var spacex = global.cardspacex
	var spacey = global.cardspacey
	var starty = global.cardstarty
	var spaceychoose = global.cardspaceychoose
	
	var length = ceil(array_length(global.card[0])/10)
	if length >= 5
	{
		width = 1.1
		size = 1
		spacex = 1
		spacey = 1.1
		spaceychoose = 1
		starty = -10
	}
	else if length <= 4
	{
		width = 1
		size = 1
		spacex = 1
		spacey = 1
		spaceychoose = 1
		starty = 0
	}


	global.cardwidth = width
	global.cardsize = size
	global.cardspacex = spacex
	global.cardspacey = spacey
	global.cardstarty = starty
	global.cardspaceychoose = spaceychoose
	room_goto(rm_choose)
}