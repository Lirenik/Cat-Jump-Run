state = "cooldown";
image_speed = 0;
image_index = 0;

if (!variable_instance_exists(id, "cooldown_time")) cooldown_time = 90;
if (!variable_instance_exists(id, "hold_time"))     hold_time = 25;
if (!variable_instance_exists(id, "proj_spd"))      proj_spd = 8;
if (!variable_instance_exists(id, "start_delay"))   start_delay = 0;

// Прибавляем индивидуальную задержку волны к базовому времени перезарядки
timer = cooldown_time + start_delay;
