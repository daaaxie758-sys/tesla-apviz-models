# tesla-apviz-models（老款 Model Y 适配，含 Aston Martin Vantage GTE）

基于 [DooperJ/tesla-apviz-models](https://github.com/DooperJ/tesla-apviz-models) 的 F1 模型，
以及 [Zhangtaiy/tesla-apviz-models-ty](https://github.com/Zhangtaiy/tesla-apviz-models-ty) 的 Cybertruck / AE86 / Harrier。

## 当前仓库里的模型

- F1 RB22 / F1 SF-26（老款 Model Y，1.4-y-old / 1.2-y-old）
- **Aston Martin Vantage GTE 2020（老款 Model Y，1.7-y-old）**

适配条件统一为 `requires.cars = ["MODEL_Y"]`、`base_sha256 = de19bdb307f9d75a5684745602d7da0356d2a789592e6d827d0462460f74bcce`
（中国区 2026.26.200.11 原厂包）。

## Aston Martin Vantage GTE 说明

- 原模型：`2020 Aston Martin Vantage GTE` by Ddiaz Design，
  来源 https://sketchfab.com/3d-models/2020-aston-martin-vantage-gte-76701626966347b5ac768fafe7d2602b
- 许可：**CC-BY-NC-SA-4.0**（署名、非商业、相同方式共享），原文见 `models/aston/LICENSE-model.txt`。
- 适配：使用老款 Y 的 `Ego/Y/Model_Y_High.tscn` + `Model_Y.gd` 骨架；车身 25 个 MeshInstance、车轮 1 个共享网格；
  轮毂 override 到 `Ego/Aston/AstonWheel.scn`；`local_dir = "Ego/Y"`、`wheel_type = 5`、Y 专属根属性与占位节点齐全。
- 限制：原模型是合并的车身网格，没有独立车门/前后箱盖/灯组；因此在车机上只有**外观与车轮**，车门、箱盖、动态灯光不会有可见动作；车轮转动由车机脚本驱动。
- 为保留观感，v1.2 恢复了内饰/WindowInside/SeatBelt 网格（车体约 21 万三角面）；车灯与内饰使用原模型的 emissive 贴图开启自发光。

原版 F1 / Cybertruck / AE86 / Harrier 的说明与署名见各自模型目录和上游 README。

## 使用

1. 把补丁覆盖到你的 GitHub fork（apviz.json + models/aston/ + README.md）；
2. 车机「车辆模型」→ 订阅 → 刷新；
3. 下载 `Aston Martin Vantage GTE 2020（老款 Model Y）`，P 挡点使用。

上游模型版权归原作者所有；Aston 模型按 CC-BY-NC-SA-4.0 分发，修改版需保留署名与相同许可。


## Lamborghini Terzo Millennio 说明

- 原模型：`( FREE ) Lamborghini Terzo Millennio` by SDC PERFORMANCE™，
  来源 https://sketchfab.com/3d-models/free-lamborghini-terzo-millennio-7ad3dffa9d344c3c978eafcc220cb709
- 许可：**CC-BY-NC-4.0**（署名、非商业），原文见 `models/terzo/LICENSE-model.txt`。
- 适配：只取主车 `Lambo T M 126`；去掉展示用的备用轮/散件/副车玻璃；车身 64 个网格、轮毂三网格场景（轮毂 override 到 `Ego/Terzo/TerzoWheel.tscn`）。
- 保留原模型的橙色轮毂与霓虹自发光；车轮按车速/转向由车机脚本驱动。
- 动态：车门固定为原模型闭合状态（剪刀门动画已移除）；后刹车灯由车机刹车信号控制（源模型红色尾灯带+第三刹车灯）；新增后尾翼（源模型主翼面，双支架）。前后箱盖、转向灯、倒车灯、尾翼动作仍为静态。
- v1.5：轮毂改回源模型原装，修复车机/预览里轮毂不对的问题；继续为车机环境压暗材质避免发白。


## 新增三个模型（老款 Model Y）

- **Porsche 911 GT3 RS（Custom）**：源模型 TEJAZ_GTR，CC-BY-4.0；保留原车贴图与颜色，车轮静态。
- **[Dirt 2] Dallenbach Special**：源模型 VuckyZ，CC-BY-NC-SA-4.0；保留原车贴图与颜色，车轮静态。

三个模型都使用老款 Y 骨架 `Ego/Y/Model_Y_High.tscn`，所有原装车轮静态显示（`wheel_model_path_override` 指向空的 `EmptyWheel.tscn`），没有车门/尾翼/灯组联动。**v1.1 重做：恢复源模型原始材质、颜色、金属度/粗糙度与贴图，不再改色；仅做坐标归一化和保守减面。**


### Dallenbach v1.2 联动
- 左前/右前/左后/右后四个车门开合
- 前机盖开合
- 尾翼动作
- 预览增加 `shot_doors.jpg`（打开状态）
- 车轮仍为源模型静态原装；前后灯与轮毂转动下一版接入


### Dallenbach v1.3 联动补充
- 前大灯接入：灯组几何常显，根据老 Y 的 `Headlights` 节点状态切换点亮/熄灭材质
- 仍然具备四门、前机盖、尾翼动作
- 车轮转动与转向、刹车灯/转向灯/倒车灯待继续接入


### Dallenbach v1.4 轮毂联动
- 前轮/后轮分别使用源轮毂+轮胎模型，按车型轮距重设四个轮位
- 老 Y 车轮驱动接管轮毂转动与转向
- 四门、前机盖、尾翼、大灯联动保持


### Aston v1.6 轮毂联动
- 四轮改为独立动态轮组，前后轮使用源模型轮毂/轮胎
- 按 Aston 实际轮距和轮心位置重设轮位
- 老 Y 车轮驱动接管轮毂转动与转向
- 车身、玻璃、车灯仍保持源材质


### Aston v1.7 灯组联动
- 前大灯接入：跟随老 Y 的 `Headlights` 节点状态
- 刹车灯接入：跟随 `Brake_Lights_Left/Right/Center` 任一状态
- 转向灯接入：跟随 `Left_Turn_Signal/Right_Turn_Signal` 任一状态
- 灯组几何常显，源材质与颜色保持


### Lamborghini v1.6 灯光联动补充
- 刹车灯保持
- 转向灯接入源模型橙色灯组，跟随老 Y 左右转向灯状态
- 倒车灯接入源模型白色灯组，跟随老 Y 倒车灯状态
- 尾翼、后备箱动作仍待接入；剪刀门保持关闭


### Lamborghini v1.7 尾翼/后备箱
- 尾翼拆成独立动态件，跟随老 Y 的 Hood 动画
- 后备箱拆成独立动态件，跟随老 Y 的 Trunk 动画
- 转向灯、倒车灯、刹车灯联动保持；剪刀门保持关闭


### Porsche v1.2 动态轮毂
- 使用源模型原始整车几何（未减面），避免侧进气/轮毂细节丢失
- 前轮/后轮分别使用源轮组，按 Porsche 实际轮心重设四个轮位
- 老 Y 车轮驱动接管轮毂转动与转向
- 源材质、颜色保持


### Dallenbach v1.5 尾灯联动
- 源模型没有独立尾部灯组，增加小型尾灯几何并接入刹车灯、转向灯、倒车灯联动
- 其余门、机盖、尾翼、大灯、动态轮毂保持


### Porsche v1.3 灯组联动
- 大灯接入：跟随老 Y 的 `Headlights`
- 刹车灯接入：跟随 `Brake_Lights_Left/Right/Center`
- 灯组几何常显，源颜色保持
- 转向灯、倒车灯在源材质中没有独立灯组，后续再评估

## Porsche 911 / Ferrari SF90 XX（老款 Model Y）

- 来源：cars.gao-fei.com 的 Porsche 911 与 Ferrari SF90 XX。
- 当前版本：Porsche 911 `0.12-y-old`；Ferrari SF90 XX `0.11-y-old`。
- 车身颜色：911 站点橙色；SF90 XX 银色。0.8/0.7 起使用原版完整材质槽、清漆、玻璃和 HDRI 探针环境。
- 联动：四轮、左右车门、大灯、刹车灯、左右转向/双闪、倒车灯。
- 视觉：按源模型拆出四轮、车门，避免静态重复件；源贴图已转为 512 级别 stex 打包。
- 预览：使用与车机 `StudioOverride` 相同的预览灯光环境渲染。
- 已知限制：源模型本身没有独立贴图的材质仍为纯色；贴图已降分辨率以适应 Atom；SF90/911 车门开合依赖原车 `LFDoorAnimation`/`RFDoorAnimation`，最终效果以车机为准。
