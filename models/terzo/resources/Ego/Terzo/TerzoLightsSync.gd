extends Spatial
var mode = "turn"
func _process(delta):
    var on = false
    var root = get_parent()
    if root != null:
        if mode == "turn":
            for nm in ["Left_Turn_Signal", "Right_Turn_Signal"]:
                var b = root.find_node(nm, true, false)
                if b != null and b is VisualInstance and b.visible:
                    on = true
        elif mode == "reverse":
            for nm in ["Reverse_Lights_Left", "Reverse_Lights_Right"]:
                var b = root.find_node(nm, true, false)
                if b != null and b is VisualInstance and b.visible:
                    on = true
    var gon = get_node_or_null("OnLights")
    var goff = get_node_or_null("OffLights")
    if gon != null: gon.visible = on
    if goff != null: goff.visible = not on
