extends Spatial
var mode = "headlight"
func _process(delta):
    var on = false
    if mode == "headlight":
        var b = get_node_or_null("../Headlights")
        on = b != null and b.visible
    elif mode == "brake":
        var names = ["../Brake_Lights_Left", "../Brake_Lights_Right", "../Brake_Lights_Center"]
        for p in names:
            var b = get_node_or_null(p)
            if b != null and b.visible:
                on = true
    elif mode == "turn":
        var names = ["../Left_Turn_Signal", "../Right_Turn_Signal"]
        for p in names:
            var b = get_node_or_null(p)
            if b != null and b.visible:
                on = true
    var gon = get_node_or_null("OnLights")
    var goff = get_node_or_null("OffLights")
    if gon != null: gon.visible = on
    if goff != null: goff.visible = not on