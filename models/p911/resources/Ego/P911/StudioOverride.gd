extends Node
var _timer=0.0
var _env

func _ready():
    _env=_make_env()
    call_deferred("_apply")
    set_process(true)

func _process(delta):
    _timer+=delta
    if _timer>0.5:
        _timer=0.0
        _apply()

func _make_env():
    var env=Environment.new()
    env.background_mode=Environment.BG_COLOR
    env.background_color=Color(24.0/255.0,27.0/255.0,36.0/255.0)
    env.ambient_light_color=Color(0.62,0.67,0.78)
    env.ambient_light_energy=0.9
    env.tonemap_mode=Environment.TONE_MAPPER_LINEAR
    env.tonemap_exposure=1.0
    env.glow_enabled=true
    env.glow_intensity=0.25
    env.glow_strength=0.8
    env.glow_bloom=0.0
    env.glow_hdr_threshold=1.0
    return env

func _collect(n,out):
    for c in n.get_children():
        out.append(c)
        _collect(c,out)

func _apply():
    var vp=get_viewport()
    if vp==null:
        return
    var nodes=[]
    _collect(vp,nodes)
    for n in nodes:
        var c=n.get_class()
        if (c=="DirectionalLight" or c=="OmniLight" or c=="SpotLight") and not n.is_in_group("studio_override") and n.visible:
            n.visible=false
    var found=0
    for n in nodes:
        if n.get_class()=="WorldEnvironment":
            n.environment=_env
            found+=1
    if found==0:
        var we=WorldEnvironment.new()
        we.environment=_env
        add_child(we)
    var w=vp.find_world()
    if w!=null:
        w.environment=_env
    if not has_node("StudioKey"):
        _add_light("StudioKey", Vector3(-52,42,0), 1.4, Color(1.0,0.97,0.92), true)
        _add_light("StudioFill", Vector3(-22,-140,0), 0.45, Color(0.8,0.86,1.0), false)
        _add_light("StudioRim", Vector3(-35,175,0), 0.55, Color(1,1,1), false)

func _add_light(nm, rot, energy, col, shadows):
    var l=DirectionalLight.new()
    l.name=nm
    l.rotation_degrees=rot
    l.light_energy=energy
    l.light_color=col
    l.shadow_enabled=shadows
    if shadows:
        l.shadow_bias=0.03
        l.directional_shadow_max_distance=50.0
    l.add_to_group("studio_override")
    add_child(l)