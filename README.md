# tesla-apviz-models（老款 Model Y 适配，含 Aston Martin Vantage GTE）

基于 [DooperJ/tesla-apviz-models](https://github.com/DooperJ/tesla-apviz-models) 的 F1 模型，
以及 [Zhangtaiy/tesla-apviz-models-ty](https://github.com/Zhangtaiy/tesla-apviz-models-ty) 的 Cybertruck / AE86 / Harrier。

## 当前仓库里的模型

- F1 RB22 / F1 SF-26（老款 Model Y，1.4-y-old / 1.2-y-old）
- **Aston Martin Vantage GTE 2020（老款 Model Y，1.2-y-old）**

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
