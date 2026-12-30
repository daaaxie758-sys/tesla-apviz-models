extends Spatial
func _ready():
    set_process(true)
func _process(delta):
    var base = get_node_or_null("../Headlights")
    var on = base != null and base.visible
    var gon = get_node_or_null("OnLights")
    var goff = get_node_or_null("OffLights")
    if gon != null: gon.visible = on
    if goff != null: goff.visible = not on