extends Spatial
var mode = "headlight"
func _process(delta):
    var root = get_parent()
    if root == null: return
    var on = false
    if mode == "headlight":
        var b = root.find_node("Headlights", true, false)
        on = b != null and b is VisualInstance and b.visible
    elif mode == "brake":
        for nm in ["Brake_Lights_Left", "Brake_Lights_Right", "Brake_Lights_Center"]:
            var b = root.find_node(nm, true, false)
            if b != null and b is VisualInstance and b.visible:
                on = true
    var gon = get_node_or_null("OnLights")
    var goff = get_node_or_null("OffLights")
    if gon != null: gon.visible = on
    if goff != null: goff.visible = not on