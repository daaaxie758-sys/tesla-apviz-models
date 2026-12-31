extends Spatial
func _ready():
    set_process(true)
func _process(delta):
    var root=get_parent()
    if root==null: return
    _set("HeadOn", _vis(root,"Headlights"))
    _set("BrakeOn", _any(root,["Brake_Lights_Left","Brake_Lights_Right","Brake_Lights_Center"]))
    _set("TurnLOn", _vis(root,"Left_Turn_Signal"))
    _set("TurnROn", _vis(root,"Right_Turn_Signal"))
    _set("ReverseOn", _any(root,["Reverse_Lights_Left","Reverse_Lights_Right"]))
func _vis(root,nm):
    var n=root.find_node(nm,true,false)
    return n!=null and n is VisualInstance and n.visible
func _any(root,names):
    for nm in names:
        if _vis(root,nm): return true
    return false
func _set(name,on):
    var n=get_node_or_null(name)
    if n!=null: n.visible=on