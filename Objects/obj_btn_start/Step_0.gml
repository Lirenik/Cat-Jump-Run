var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);
if (point_in_rectangle(mx, my, x1, y1, x1 + w, y1 + h) && mouse_check_button_pressed(mb_left))
{
    room_goto(rm_levels);

}