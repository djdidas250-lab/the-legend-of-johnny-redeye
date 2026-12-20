extends CanvasLayer
signal cutscene_finished
const SLIDE_PATHS: Array[String] = [
 "res://images/Riding 1.jpg", "res://images/Riding 2.jpg", "res://images/Riding 3.jpg",
 "res://images/Riding 4.jpg", "res://images/Riding 5.jpg", "res://images/Riding 6.jpg",
 "res://images/Riding 7.jpg", "res://images/Riding 8.jpg", "res://images/Riding 9.jpg",
 "res://images/Riding 10.jpg", "res://images/Riding 11.jpg", "res://images/Riding 12.jpg",
 "res://images/Riding 13.jpg", "res://images/Riding 14.jpg", "res://images/Riding 15.jpg"
]
const RADIO_PATH := "res://images/tune radio.mp3"
const DIALOGUE_PATH := "res://images/John and Gill rollin.mp3"
const MUSIC_PATH := "res://images/Ridin Dirty - Chamillionaire.mp3"
@export var slide_textures: Array[Texture2D] = []
@export var slide_weights: Array[float] = [0.9,1.0,1.35,1.25,1.25,1.15,1.0,1.0,1.15,1.0,1.25,1.15,1.3,1.15,1.4]
@export var siren_slides: Array[int] = [4,5,8]
@export var motion_slides: Array[int] = [1,2,4,5,6,7,8,10,11,13]
@export var blood_slides: Array[int] = [2]
@export var smoke_slides: Array[int] = [3,10,11,12,13]
@export var heavy_shake_slides: Array[int] = [2,4,5,8,10,11,13]
@export var flash_slides: Array[int] = [2,8]
@export var music_duck_db := -11.0
@export var music_normal_db := -2.0
var slide_rect: TextureRect
var fx_overlay: ColorRect
var radio_player: AudioStreamPlayer
var music_player: AudioStreamPlayer
var dialogue_player: AudioStreamPlayer
var _cue_times: Array[float] = []
var _current_index := -1
var _shake_strength := 0.0
var _flash_strength := 0.0
var _blood_strength := 0.0
var _smoke_strength := 0.0
var _motion_strength := 0.0
var _zoom_progress := 0.0
var _active := false
var _radio_phase := false
func _ready() -> void:
 layer = 100
 _build_scene_nodes()
 visible = false
 set_process(false)
 radio_player.finished.connect(_on_radio_finished)
 dialogue_player.finished.connect(_on_dialogue_finished)
func _build_scene_nodes() -> void:
 var backdrop := ColorRect.new()
 backdrop.name = "Backdrop"; backdrop.color = Color.BLACK
 backdrop.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
 backdrop.mouse_filter = Control.MOUSE_FILTER_IGNORE
 add_child(backdrop)
 slide_rect = TextureRect.new()
 slide_rect.name = "SlideRect"; slide_rect.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
 slide_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
 slide_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
 slide_rect.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
 slide_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
 add_child(slide_rect)
 fx_overlay = ColorRect.new()
 fx_overlay.name = "FxOverlay"; fx_overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
 fx_overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE
 var shader_material := ShaderMaterial.new()
 shader_material.shader = load("res://shaders/cutscene_fx.gdshader") as Shader
 fx_overlay.material = shader_material
 add_child(fx_overlay)
 radio_player = AudioStreamPlayer.new(); radio_player.name = "RadioPlayer"
 radio_player.stream = load(RADIO_PATH) as AudioStream; add_child(radio_player)
 music_player = AudioStreamPlayer.new(); music_player.name = "MusicPlayer"
 music_player.stream = load(MUSIC_PATH) as AudioStream; music_player.volume_db = music_duck_db; add_child(music_player)
 dialogue_player = AudioStreamPlayer.new(); dialogue_player.name = "DialoguePlayer"
 dialogue_player.stream = load(DIALOGUE_PATH) as AudioStream; add_child(dialogue_player)
 if slide_textures.is_empty():
  for path in SLIDE_PATHS:
   var texture := load(path) as Texture2D
   if texture == null: push_error("Stage 2 cutscene image failed to load: " + path)
   else: slide_textures.append(texture)
func start_cutscene() -> void:
 if slide_textures.size() != 15 or radio_player.stream == null or music_player.stream == null or dialogue_player.stream == null:
  push_error("Stage 2 driving cutscene requires 15 images and all three audio streams.")
  cutscene_finished.emit()
  return
 visible = true; _current_index = -1; _active = true; _radio_phase = true
 _cue_times.clear(); _blood_strength = 0.0; _smoke_strength = 0.0; _flash_strength = 0.0; _shake_strength = 2.5
 _show_slide(0)
 music_player.stop(); dialogue_player.stop(); radio_player.stop()
 radio_player.play()
 set_process(true)
func _on_radio_finished() -> void:
 if not _active: return
 _radio_phase = false
 _build_cues_from_dialogue()
 music_player.volume_db = music_duck_db
 music_player.play()
 dialogue_player.play()
func _build_cues_from_dialogue() -> void:
 _cue_times.clear()
 var total_len := dialogue_player.stream.get_length()
 if total_len <= 0.0: total_len = 45.0
 var weight_sum := 0.0
 for i in range(15): weight_sum += slide_weights[i] if i < slide_weights.size() else 1.0
 var elapsed := 0.0
 for i in range(15):
  _cue_times.append(elapsed)
  elapsed += total_len * (slide_weights[i] if i < slide_weights.size() else 1.0) / maxf(weight_sum, 0.001)
func _process(delta: float) -> void:
 if not _active: return
 if not _radio_phase and dialogue_player.playing:
  var playback_position := dialogue_player.get_playback_position()
  var next_index := 0
  for i in range(_cue_times.size()):
   if playback_position >= _cue_times[i]: next_index = i
  if next_index != _current_index: _show_slide(next_index)
 _zoom_progress = minf(1.0, _zoom_progress + delta * 0.14)
 var zoom_scale := lerpf(1.0, 1.06, _zoom_progress)
 slide_rect.pivot_offset = slide_rect.size * 0.5
 slide_rect.scale = Vector2.ONE * zoom_scale
 if _shake_strength > 0.0:
  slide_rect.position = Vector2(randf_range(-_shake_strength,_shake_strength),randf_range(-_shake_strength,_shake_strength))
  _shake_strength = maxf(0.0,_shake_strength-delta*24.0)
 else: slide_rect.position = Vector2.ZERO
 _flash_strength = maxf(0.0,_flash_strength-delta*3.0)
 _blood_strength = maxf(0.0,_blood_strength-delta*0.2)
 var material := fx_overlay.material as ShaderMaterial
 if material != null:
  material.set_shader_parameter("flash_strength",_flash_strength)
  material.set_shader_parameter("blood_splatter",_blood_strength)
  material.set_shader_parameter("cabin_smoke",lerpf(float(material.get_shader_parameter("cabin_smoke")),_smoke_strength,delta*3.0))
  material.set_shader_parameter("motion_strength",lerpf(float(material.get_shader_parameter("motion_strength")),_motion_strength,delta*5.0))
  material.set_shader_parameter("static_strength",lerpf(float(material.get_shader_parameter("static_strength")),0.42 if _radio_phase else 0.05,delta*5.0))
  material.set_shader_parameter("heat_shimmer",lerpf(float(material.get_shader_parameter("heat_shimmer")),0.42 if _current_index in [6,7] else 0.18,delta*3.0))
 if dialogue_player.playing:
  music_player.volume_db = lerpf(music_player.volume_db,music_duck_db,delta*8.0)
 elif music_player.playing:
  music_player.volume_db = lerpf(music_player.volume_db,music_normal_db,delta*4.0)
func _show_slide(index: int) -> void:
 if index < 0 or index >= slide_textures.size(): return
 _current_index = index; _zoom_progress = 0.0; slide_rect.texture = slide_textures[index]
 _shake_strength = 12.5 if index in heavy_shake_slides else (3.0 if index > 0 else 2.5)
 _flash_strength = 0.8 if index in flash_slides else 0.0
 _blood_strength = 0.92 if index in blood_slides else 0.0
 _smoke_strength = 0.88 if index in smoke_slides else 0.0
 _motion_strength = 0.8 if index in motion_slides else 0.12
 var material := fx_overlay.material as ShaderMaterial
 if material != null: material.set_shader_parameter("siren_mix",0.9 if index in siren_slides else 0.05)
func _on_dialogue_finished() -> void:
 if not _active: return
 _active = false; _radio_phase = false; set_process(false)
 radio_player.stop(); music_player.stop(); dialogue_player.stop(); visible = false
 cutscene_finished.emit()
func _exit_tree() -> void:
 _active = false
 for player in [radio_player,music_player,dialogue_player]:
  if is_instance_valid(player): player.stop(); player.stream = null
