extends Spatial
func _process(delta):
    var root = get_parent()
    if root == null: return
    var brake = any_vis(root, ["Brake_Lights_Left", "Brake_Lights_Right", "Brake_Lights_Center"])
    var turn = any_vis(root, ["Left_Turn_Signal", "Right_Turn_Signal"])
    var rev = any_vis(root, ["Reverse_Lights_Left", "Reverse_Lights_Right"])
    set_mode("Brake", brake)
    set_mode("Turn", turn)
    set_mode("Reverse", rev)
func any_vis(root, names):
    for nm in names:
        var b = root.find_node(nm, true, false)
        if b != null and b is VisualInstance and b.visible:
            return true
    return false
func set_mode(mode, on):
    var g_on = get_node_or_null("On" + mode)
    var g_off = get_node_or_null("Off" + mode)
    if g_on != null: g_on.visible = on
    if g_off != null: g_off.visible = not on