if _player_ref == null:
	emit_signal("entered", null)
	return

# cambiar de escena si se indicó
if target_scene != null:
	get_tree().change_scene_to(target_scene)
	emit_signal("entered", _player_ref)
	return

# mover al nodo objetivo si se indicó
if target_node_path != NodePath(""):
	var tgt = get_node_or_null(target_node_path)
	if tgt:
		_player_ref.global_position = tgt.global_position
		emit_signal("entered", _player_ref)
		return

# mover a posición indicada si no es Vector2.ZERO
if target_position != Vector2.ZERO:
	_player_ref.global_position = target_position
	emit_signal("entered", _player_ref)
	return

# si no hay destino definido, solo emite la señal
emit_signal("entered", _player_ref)