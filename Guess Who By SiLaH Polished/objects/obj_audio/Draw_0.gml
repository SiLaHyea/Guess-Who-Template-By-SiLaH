draw_self()

scl += (image_xscale*audio - scl)*0.2

if global.mute = true
{
	scl = 0
}

draw_sprite_ext(
sprite_index,
2,
x,
y,
scl,
image_yscale,
0,
c_white,
(0.2 + audio*0.8)*image_alpha
)