// Определяем, какой трек должен играть в текущей комнате
var _target_music = noone;

if (room == rm_menu || room == rm_levels) {
    // В главном меню и выборе уровней играет музыка меню
    _target_music = snd_music_menu;
} else {
    // Во всех остальных комнатах (level1..level10) играет музыка уровней
    _target_music = snd_music_level;
}

// Меняем музыку ТОЛЬКО если нужный трек отличается от того, что уже играет
// (благодаря этому при room_restart() или переходе из rm_menu в rm_levels музыка не прерывается и не дублируется!)
if (current_music != _target_music) {
    // Останавливаем старый трек, если он играл
    if (current_music != noone) {
        audio_stop_sound(current_music);
    }
    
    // Запускаем новый трек по кругу (true = зациклить)
    current_music = _target_music;
    if (current_music != noone) {
        audio_play_sound(current_music, 10, true);
    }
}
