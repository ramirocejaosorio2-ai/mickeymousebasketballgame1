sprite_index = spr_mouse;
keyboard_string = "";

// --- INFLATION SETTINGS ---
scale_current = 1.0;
scale_target  = 1.0;
pump_power    = 0.15;
leak_rate     = 0.001;
smooth_speed  = 0.2;

// --- PUMP POSITIONING ---
side_gap    = 24;
pump_x      = 0;
pump_y      = 0;
pump_squash = 1.0;

// --- MUSIC SETUP (Song: bbp) ---
is_muted = false;
if (!audio_is_playing(bbp)) {
    audio_play_sound(bbp, 10, true);
}

// --- CAMERA SETUP ---
view_enabled    = true;
view_visible[0] = true;
cam_base_w      = camera_get_view_width(view_camera[0]);
cam_base_h      = camera_get_view_height(view_camera[0]);
cam_zoom        = 1.0;

// --- UI BUTTONS ---
var _btn_y2 = 125 + sprite_get_height(spr_pump);
var _btn_y3 = _btn_y2 + sprite_get_height(spr_reset) + 10;

ui_buttons = [
    { id: "pump",  spr: spr_pump,  x: 25, y: 115 },
    { id: "reset", spr: spr_reset, x: 25, y: _btn_y2 },
    { id: "mute",  label: "Music: ON [M]", x: 25, y: _btn_y3, w: 180, h: 35 }
];

// --- HELPER FUNCTIONS ---
pump_air = function() {
    scale_target += pump_power;
    pump_squash   = 0.65;
};

toggle_mute = function() {
    is_muted = !is_muted;
    audio_sound_gain(bbp, is_muted ? 0 : 1, 100);
    ui_buttons[2].label = is_muted ? "Music: OFF [M]" : "Music: ON [M]";
};

check_cheats = function() {
    if (string_pos("mayz4dayz", string_lower(keyboard_string)) > 0) {
        keyboard_string = "";
        url_open("steam://run/2231450");
    }
    if (string_length(keyboard_string) > 30) {
        keyboard_string = string_delete(keyboard_string, 1, 15);
    }
};
