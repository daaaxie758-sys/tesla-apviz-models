extends Spatial
func _ready():
    var socket = get_parent()
    if socket == null:
        return
    var rear = "LR" in socket.name or "RR" in socket.name
    var hf = get_node_or_null("Wheel/HubFront")
    var hr = get_node_or_null("Wheel/HubRear")
    if hf != null: hf.visible = not rear
    if hr != null: hr.visible = rear