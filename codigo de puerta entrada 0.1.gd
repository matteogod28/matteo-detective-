
@export var enter_action: String = “ui_accept”            # tecla para entrar (E / aceptar)@export var show_prompt: bool = true@export var prompt_label_path: NodePath = NodePath(””)   # ruta a Label que mostrará el prompt@export var target_scene: PackedScene = null             # si se quiere cambiar de escena@export var target_node_path: NodePath = NodePath(””)    # alternativa: nodo destino en la misma escena@export var target_position: Vector2 = Vector2.ZERO      # alternativa: posición destino@export var enter_cooldown: float = 0.5                  # bloqueo entre entradas

var _player_in_range: bool = falsevar _player_ref = nullvar _last_enter_time: float = -100.0

func _ready() -> void:input_pickable = trueconnect(“input_event”, Callable(self, “_on_input_event”))connect(“body_entered”, Callable(self, “_on_body_entered”))connect(“body_exited”, Callable(self, “_on_body_exited”))_set_prompt_visible(false)

func _on_body_entered(body: Node) -> void:if body.is_in_group(“player”):_player_in_range = true_player_ref = body_set_prompt_visible(true)

func _on_body_exited(body: Node) -> void:if body == _player_ref:_player_in_range = false_player_ref = null_set_prompt_visible(false)

func _process(delta: float) -> void:if _player_in_range and Input.is_action_just_pressed(enter_action):_enter()

func _on_input_event(viewport, event, shape_idx) -> void:# click/tap sobre la puerta (para móvil también)if event is InputEventMouseButton and event.pressed and event.button_index == MouseButton.LEFT:_enter()

func _enter() -> void:if OS.get_unix_time() - _last_enter_time < enter_cooldown:return_last_enter_time = OS.get_unix_time()