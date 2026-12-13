extends SceneTree

const ENVIRONMENTAL_ATMOSPHERE := preload("res://scripts/environmental_atmosphere.gd")
const MAX_CAPTURE_WIDTH := 1280

const PANORAMAS := [
	{"label": "leaside_drive", "street": "LEASIDE DRIVE", "path": "res://images/Leaside Drive.png", "normalize": true},
	{"label": "mcrae", "street": "McRAE DRIVE", "path": "res://images/MCrae.png", "normalize": false},
	{"label": "newleaf_crescent", "street": "NEWLEAF CRESCENT", "path": "res://images/Newleaf.png", "normalize": false},
	{"label": "leaside_drive_part_2", "street": "WOODLAWN PARK", "path": "res://images/Leaside Part 2.png", "normalize": true},
	{"label": "woodlawn_park", "street": "WOODLAWN PARK PLAYGROUND", "path": "res://images/Woodlawn Park.png", "normalize": true}
]

func _initialize() -> void:
	call_deferred("_run_capture")

func _run_capture() -> void:
	Engine.max_fps = 60
	var output_dir := ProjectSettings.globalize_path("res://build/atmosphere-captures/stage1")
	var mkdir_error := DirAccess.make_dir_recursive_absolute(output_dir)
	if mkdir_error != OK and not DirAccess.dir_exists_absolute(output_dir):
		push_error("Could not create Stage One atmosphere capture directory: %s" % mkdir_error)
		quit(1)
		return

	for panorama in PANORAMAS:
		var source := load(str(panorama["path"])) as Texture2D
		if source == null:
			push_error("Missing Stage One panorama: %s" % panorama["path"])
			quit(1)
			return
		var texture: Texture2D = source
		if bool(panorama["normalize"]):
			var image := source.get_image()
			if image == null or image.is_empty() or image.get_height() <= 0:
				push_error("Could not read panorama pixels: %s" % panorama["path"])
				quit(1)
				return
			var target_width := int(round(float(image.get_width()) * 512.0 / float(image.get_height())))
			image.resize(target_width, 512, Image.INTERPOLATE_LANCZOS)
			texture = ImageTexture.create_from_image(image)

		# Bound the software-rendered QA viewport while keeping the complete panorama visible.
		# Uniform scaling preserves aspect ratio and all effect coordinates, unlike cropping.
		var capture_scale := minf(1.0, float(MAX_CAPTURE_WIDTH) / float(texture.get_width()))
		var capture_size := Vector2i(
			maxi(1, int(round(float(texture.get_width()) * capture_scale))),
			maxi(1, int(round(512.0 * capture_scale)))
		)
		root.size = capture_size
		await process_frame

		var source_frame := texture.get_image()
		if source_frame == null or source_frame.is_empty():
			push_error("Could not read source panorama for comparison: %s" % panorama["path"])
			quit(1)
			return
		if source_frame.get_width() != capture_size.x or source_frame.get_height() != capture_size.y:
			source_frame.resize(capture_size.x, capture_size.y, Image.INTERPOLATE_LANCZOS)
		var source_output_path := output_dir.path_join("%s_source.png" % panorama["label"])
		if source_frame.save_png(source_output_path) != OK:
			push_error("Could not save source panorama: %s" % source_output_path)
			quit(1)
			return

		var world := Node2D.new()
		world.name = "AtmosphereCaptureWorld"
		world.material = ENVIRONMENTAL_ATMOSPHERE.create_background_grade_material(0.30)
		world.light_mask = 2
		world.scale = Vector2.ONE * capture_scale
		root.add_child(world)

		var background := Sprite2D.new()
		background.name = "PanoramaUnderTest"
		background.texture = texture
		background.centered = false
		background.light_mask = 2
		background.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
		# Keep the source sky and panorama untouched, matching the actual game.
		world.add_child(background)

		var atmosphere := ENVIRONMENTAL_ATMOSPHERE.new() as Node2D
		atmosphere.call("configure", float(texture.get_width()), str(panorama["street"]))
		world.add_child(atmosphere)

		var camera := Camera2D.new()
		camera.position = Vector2(float(texture.get_width()) * 0.5, 256.0)
		camera.zoom = Vector2.ONE
		world.add_child(camera)
		camera.make_current()

		for _frame in range(8):
			await process_frame
		await RenderingServer.frame_post_draw

		var streetlights := 0
		var fires := 0
		var smoke := 0
		var amber_glows := 0
		var street_embers := 0
		for effect in atmosphere.get_children():
			if effect is PointLight2D and str(effect.name).begins_with("StreetlightGlow_"):
				streetlights += 1
			elif effect is PointLight2D and str(effect.name).begins_with("DistantFireGlow_"):
				fires += 1
			elif effect is CPUParticles2D and str(effect.name).begins_with("RollingFireSmoke_"):
				smoke += 1
			elif effect is Sprite2D and str(effect.name).begins_with("DistantFireAmber_"):
				amber_glows += 1
			elif effect is CPUParticles2D and str(effect.name) == "StreetRisingEmbers":
				street_embers += 1
		if streetlights < 5 or fires < 2 or smoke < 2 or amber_glows < 2 or street_embers != 1:
			push_error("Incomplete atmosphere layers for %s: lights=%d fire=%d smoke=%d amber_glows=%d" % [panorama["label"], streetlights, fires, smoke, amber_glows])
			quit(1)
			return

		var frame := root.get_texture().get_image()
		if frame == null or frame.is_empty():
			push_error("Rendered panorama capture was empty: %s" % panorama["label"])
			quit(1)
			return
		var output_path := output_dir.path_join("%s.png" % panorama["label"])
		var save_error := frame.save_png(output_path)
		if save_error != OK or not FileAccess.file_exists(output_path) or FileAccess.get_file_as_bytes(output_path).is_empty():
			push_error("Could not save panorama capture: %s" % output_path)
			quit(1)
			return
		print("STAGE_ONE_ATMOSPHERE_CAPTURE_SAVED=", output_path, " size=", capture_size, " scale=", capture_scale, " lights=", streetlights, " fires=", fires, " smoke=", smoke, " amber_glows=", amber_glows, " street_embers=", street_embers)
		world.queue_free()
		await process_frame

	print("STAGE_ONE_ATMOSPHERE_CAPTURE_COUNT=", PANORAMAS.size())
	print("STAGE_ONE_ATMOSPHERE_VISUAL_CAPTURE_COMPLETE")
	quit(0)
