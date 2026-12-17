global.maxsound = 1
global.musicwaitbetween = 600

draw_set_font(fnt_main)
draw_set_halign(fa_center)

audio_set_master_gain(0, global.maxsound/2)

u = 0

global.helpme = 0

global.seed = ""
global.randomcardssprites = []
global.randomcardsnames = []
global.randomcards = []

global.mute = false

global.choosencardname = ""
global.choosennumber = undefined

global.roomwidth = 1366
global.roomheight = 768

global.cardclikcable = 1
global.warning = 0

global.cardwidth = 1
global.cardsize = 1
global.cardspacex = 1
global.cardspacey = 1
global.cardspaceychoose = 1
global.cardstarty = 0

//music
global.musics = []
global.musicnames = []

global.musicwich = 0

global.allcategories = []
global.allcategorienames = []

global.mainmusic = undefined

global.card = undefined

//dosya okuma
global.path_categories = game_save_id + "Categories\\"
global.path_musics = game_save_id + "Musics\\"

if (!directory_exists(global.path_categories))
{
	directory_create("Categories/")
}
if (!directory_exists(global.path_musics))
{
	directory_create("Musics/")
}
if !(file_exists(game_save_id + "READ ME.txt"))
{
	var txt = file_text_open_write(game_save_id + "READ ME.txt")
	
	file_text_write_string(txt, "ADDING CUSTOM CATEGORIES:")
	file_text_writeln(txt)
	file_text_write_string(txt, "Add your custom categories to the category folder, your folder should contain 0 to 50 pictures. (more than 50 won't fit to the screen and i am too lazy to make it scrollable)")
	file_text_writeln(txt)
	file_text_write_string(txt, "Your category folder name will be displayed in category select menu, make sure to change it the way you want.")
	file_text_writeln(txt)
	file_text_write_string(txt, "Your pictures' names will be displayed as the character names, make sure to change them the way you want.")
	file_text_writeln(txt)
	file_text_write_string(txt, "Supported types: png, jpg, jpeg, animated gifs (yes, animations will be displayed), webp (webp files will be converted to pngs automatically)")
	file_text_writeln(txt)
	file_text_write_string(txt, "Any resolution should be okay, but make sure you character is centered on x axis in your pictures.")
	file_text_writeln(txt)
	file_text_write_string(txt, "Please do not put your pictures to the categories folder, instead what you should do is put in 'the folder that contains the pictures'")
	file_text_writeln(txt)
	file_text_writeln(txt)
	file_text_write_string(txt, "ADDING CUSTOM MUSIC:")
	file_text_writeln(txt)
	file_text_write_string(txt, "You can also put custom musics to the Musics folder, but mp3 files aren't supported so make sure to convert to .ogg before you do so.")
	file_text_writeln(txt)
	file_text_write_string(txt, "Tracks should play in a random order while playing.")
	file_text_writeln(txt)
	file_text_write_string(txt, "(You can put your songs directly in to the Musics folder unlike categories.)")
	file_text_writeln(txt)
	file_text_writeln(txt)
	file_text_write_string(txt, "RANDOM MODE:")
	file_text_writeln(txt)
	file_text_write_string(txt, "To play the random mode, you should generate a seed, copy and send it to your friend for them to paste in. So you both should have the same layout")
	file_text_writeln(txt)
	file_text_write_string(txt, "Make sure both of you have the same categories loaded for it to work. (i might add a system where you can choose which categories to be included if enough people wants it)")
	file_text_writeln(txt)
	file_text_writeln(txt)
	file_text_write_string(txt, "CONTROLS:")
	file_text_writeln(txt)
	file_text_write_string(txt, "Left and right arrows to skip to the next track.")
	file_text_writeln(txt)
	file_text_write_string(txt, "Up and down arrows to change volume")
	file_text_writeln(txt)
	file_text_writeln(txt)
	file_text_writeln(txt)
	file_text_writeln(txt)
	file_text_write_string(txt, "Game might take a while to open if you added so many pictures, but everything should work fine outside of that.")
	file_text_writeln(txt)
	file_text_write_string(txt, "If you find any crash or a bug, or you want a feature to be added in, you can write it on itch.")
	
	file_text_close(txt)
}

//müzikleri işle
var _musics = file_find_first(global.path_musics + "*.ogg", 0)
while _musics != ""
{
	show_debug_message(_musics)
	var _name = string_copy(_musics, 1, string_length(_musics) - 4)
	var _sound = audio_create_stream(global.path_musics + _musics)
	if _sound != -1
	{
		array_push(global.musicnames, _name)
		array_push(global.musics, _sound)
	}
	_musics = file_find_next()
}
file_find_close()

//müzik sırası
global.musicqueue = []
for (var i = 0; i < array_length(global.musics); i++)
{
    array_push(global.musicqueue, i)
}
start_song = undefined
if array_length(global.musics) > 0
{
	start_song = global.musics[irandom(array_length(global.musics) - 1)]
}

//Kategori isimlerini listele
var _file = file_find_first(global.path_categories + "*", fa_directory)
var _all_folder_names = []

while _file != ""
{
	if _file != "." and _file != ".."
	{
		array_push(_all_folder_names, _file)
	}

	_file = file_find_next()
}

file_find_close()

array_sort(_all_folder_names, true)

show_debug_message(_all_folder_names)


//Resimleri işle
for (var i = 0; i < array_length(_all_folder_names); i++)
{
	_file = _all_folder_names[i]
	
	array_push(global.allcategorienames, _file)
	
	var array_that_will_hold_the_sprites = []
	var array_that_will_hold_the_names = []
	
	var _the_folder = global.path_categories + _file + "\\"
	
	var _pictures = file_find_first(_the_folder + "*", 0)
	
	while (_pictures != "")
	{
		var picture_name_length = string_length(_pictures)
		
		if (picture_name_length >= 5)
		{
			var _ext = string_lower(string_copy(_pictures, picture_name_length - 3, 4))
			var _ext2 = string_lower(string_copy(_pictures, picture_name_length - 4, 5))
			
			if (_ext == ".png" or _ext == ".jpg" or _ext == ".gif" or _ext2 == ".webp" or _ext2 == ".jpeg")
			{
				var _name = undefined
				
				if (_ext2 != ".webp" and _ext2 != ".jpeg")
				{
					_name = string_copy(_pictures, 1, picture_name_length - 4)
				}
				else
				{
					_name = string_copy(_pictures, 1, picture_name_length - 5)
				}
				
				var _sprite = -1
				
				if (_ext == ".png" or _ext == ".jpg" or _ext2 == ".jpeg" or _ext2 == ".webp")
				{
					if (_ext2 != ".webp")
					{
						_sprite = sprite_add(
							_the_folder + _pictures,
							1,
							false,
							false,
							0,
							0
						)
					}
					
					if (_sprite == -1)
					{
						_sprite = sprite_add_webp(_the_folder + _pictures)
					}
				}
				else if (_ext == ".gif")
				{
					_sprite = sprite_add_gif(_the_folder + _pictures, 0, 0, [])
				}
				
				array_push(array_that_will_hold_the_sprites, _sprite)
				array_push(array_that_will_hold_the_names, _name)
				
				sort_together(array_that_will_hold_the_names, array_that_will_hold_the_sprites)
				show_debug_message("Picture done: " + _name)
			}
		}
		_pictures = file_find_next()
	}
	
    file_find_close()
	
    var array_that_will_hold_both = []
	
    array_push(array_that_will_hold_both, array_that_will_hold_the_sprites)
    array_push(array_that_will_hold_both, array_that_will_hold_the_names)
	
    array_push(global.allcategories, array_that_will_hold_both)
	
	show_debug_message("Category done: --------------------------------->   " + _all_folder_names[i])
}
repeat(5)
{
	show_debug_message("DONE")
}