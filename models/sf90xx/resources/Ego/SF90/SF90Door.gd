extends Spatial
export(String) var anim_name = "LFDoorAnimation"
export(float) var angle = -60.0
func _ready():
    set_process(true)
func _process(delta):
    var ap=get_node_or_null("../"+anim_name)
    var t=0.0
    if ap!=null and ap.current_animation!="":
        var l=ap.current_animation_length
        if l>0.0: t=clamp(ap.current_animation_position/l,0.0,1.0)
    rotation_degrees.y=angle*t