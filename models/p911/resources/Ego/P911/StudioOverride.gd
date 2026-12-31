extends Node
var _timer=0.0
var _env
var _dome
var _probe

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
    env.background_color=Color(0.01,0.012,0.016)
    env.ambient_light_color=Color(0.35,0.37,0.42)
    env.ambient_light_energy=0.25
    env.tonemap_mode=Environment.TONE_MAPPER_ACES
    env.tonemap_exposure=0.85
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

func _ensure_dome():
    if has_node("StudioHDRDome"):
        return
    var mat=SpatialMaterial.new()
    mat.flags_unshaded=true
    mat.albedo_texture=load("res://Ego/P911/studio_fj.hdr")
    mat.params_cull_mode=SpatialMaterial.CULL_DISABLED
    var sphere=SphereMesh.new()
    sphere.radius=20.0
    sphere.height=40.0
    sphere.radial_segments=64
    sphere.rings=32
    _dome=MeshInstance.new()
    _dome.name="StudioHDRDome"
    _dome.mesh=sphere
    _dome.material_override=mat
    _dome.layers=2
    add_child(_dome)

func _ensure_probe():
    if has_node("StudioProbe"):
        return
    _probe=ReflectionProbe.new()
    _probe.name="StudioProbe"
    _probe.extents=Vector3(20.0,20.0,20.0)
    _probe.origin_offset=Vector3(0.0,0.6,0.0)
    _probe.update_mode=0
    _probe.interior_enable=true
    _probe.box_projection=false
    _probe.cull_mask=3
    _probe.intensity=1.0
    _probe.max_distance=100.0
    add_child(_probe)

func _apply():
    var vp=get_viewport()
    if vp==null:
        return
    _ensure_dome()
    _ensure_probe()
    var nodes=[]
    _collect(vp,nodes)
    for n in nodes:
        var c=n.get_class()
        if (c=="DirectionalLight" or c=="OmniLight" or c=="SpotLight") and not n.is_in_group("studio_override") and n.visible:
            n.visible=false
        if c=="Camera":
            n.cull_mask=n.cull_mask & ~2
            if n.cull_mask==0:
                n.cull_mask=1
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
    if not has_node("StudioCabin"):
        var cl=OmniLight.new()
        cl.name="StudioCabin"
        cl.translation=Vector3(0.0,0.85,0.0)
        cl.light_energy=2.2
        cl.light_color=Color(1.0,0.85,0.65)
        cl.omni_range=2.6
        cl.shadow_enabled=false
        cl.add_to_group("studio_override")
        add_child(cl)
    if not has_node("StudioKey"):
        _add_light("StudioKey", Vector3(-52,42,0), 0.9, Color(1.0,0.97,0.92), true)
        _add_light("StudioFill", Vector3(-22,-140,0), 0.3, Color(0.8,0.86,1.0), false)
        _add_light("StudioRim", Vector3(-35,175,0), 0.35, Color(1,1,1), false)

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
