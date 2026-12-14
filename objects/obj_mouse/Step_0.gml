var _mx    = device_mouse_x_to_gui(0);
var _my    = device_mouse_y_to_gui(0);
var _click = mouse_check_button_pressed(mb_left);

// --- CHEATS & HOTKEYS ---
check_cheats();
if (keyboard_check_pressed(vk_space)) pump_air();
if (keyboard_check_pressed(ord("R"))) room_restart();
if (keyboard_check_pressed(ord("M"))) toggle_mute();

// --- UI BUTTON CLICKS ---
if (_click) {
    for (var i = 0; i < array_length(ui_buttons); i++) {
        var _b = ui_buttons[i];
        var _w = variable_struct_exists(_b, "spr") ? sprite_get_width(_b.spr) : _b.w;
        var _h = variable_struct_exists(_b, "spr") ? sprite_get_height(_b.spr) : _b.h;
        
        if (point_in_rectangle(_mx, _my, _b.x, _b.y, _b.x + _w, _b.y + _h)) {
            if (_b.id == "pump")  pump_air();
            if (_b.id == "reset") room_restart();
            if (_b.id == "mute")  toggle_mute();
        }
    }
}

// --- SCALING & SIDE-BY-SIDE ALIGNMENT ---
scale_target  = max(1.0, scale_target - leak_rate);
scale_current = lerp(scale_current, scale_target, smooth_speed);
pump_squash   = lerp(pump_squash, 1.0, 0.2);

image_xscale = scale_current;
image_yscale = scale_current;

var _mouse_half_w = (sprite_get_width(spr_mouse) * scale_current) * 0.5;
var _pump_half_w  = sprite_get_width(spr_bbp) * 0.5;
pump_x = x - _mouse_half_w - _pump_half_w - side_gap;
pump_y = bbox_bottom;

// --- PITCH MUSIC SLIGHTLY AS HE GROWS ---
var _pitch = clamp(1.0 + ((scale_current - 1.0) * 0.02), 1.0, 1.5);
audio_sound_pitch(bbp, _pitch);

// --- AUTO-ZOOM CAMERA ---
var _sprite_w    = sprite_get_width(spr_mouse) * scale_current;
var _sprite_h    = sprite_get_height(spr_mouse) * scale_current;
var _target_zoom = max(1.0, _sprite_h / (cam_base_h * 0.65), _sprite_w / (cam_base_w * 0.65));

cam_zoom = lerp(cam_zoom, _target_zoom, 0.15);

var _new_w    = cam_base_w * cam_zoom;
var _new_h    = cam_base_h * cam_zoom;
var _center_x = mean(bbox_left, bbox_right);
var _center_y = mean(bbox_top, bbox_bottom);

camera_set_view_size(view_camera[0], _new_w, _new_h);
camera_set_view_pos(view_camera[0], _center_x - (_new_w * 0.5), _center_y - (_new_h * 0.5));
