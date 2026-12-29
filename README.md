# tesla-apviz-models（老款 Model Y / Intel MCU2 适配）

基于 [DooperJ/tesla-apviz-models](https://github.com/DooperJ/tesla-apviz-models) 的 F1 RB22 / SF-26 自车模型，
针对**老款 Model Y（Intel Atom MCU2）**的自车场景做了适配。

## 适配依据（来自实车日志）

- 车型：`load_ego:MODEL_Y`
- 自车场景：`res://Ego/Y/Model_Y_High.tscn`
- 根脚本：`res://mobile/scripts/Vehicles/Model_Y.gd`
- 原厂包 SHA-256：`de19bdb307f9d75a5684745602d7da0356d2a789592e6d827d0462460f74bcce`（2026.26.200.11）
- 轮毂配置：`HELIX_V2_20`（模型自带 `wheel_model_path_override`，不依赖轮毂场景）

## 与原版 Model 3 仓库的区别

- 两个模型的自车场景路径由 `Ego/3/Model_3.tscn` 改为 `Ego/Y/Model_Y_High.tscn`；
- 根脚本由 `Model_3.gd` 改为 `Model_Y.gd`；
- `requires.cars` 改为 `MODEL_Y`，`base_sha256` 只保留上述老款 Y 的原厂包哈希；
- 模型 ID 改为 `rb22yl` / `sf26yl`，避免与其他仓库里的 `rb22` / `sf26` 混淆；
- 其余网格、材质、灯光、动画资源沿用上游 F1 模型。

## 在车机上订阅

1. 把本仓库上传到一个公开 GitHub / GitLab 仓库；
2. 打开车机「车辆模型」→ 订阅 → 添加仓库，填你的仓库链接；
3. 在模型页下载 `F1 RB22（老款 Model Y）` 或 `F1 SF-26（老款 Model Y）`；
4. 挂 P 挡，点「使用」。旋转预览图沿用上游渲染结果，实际模型以车机显示为准。

切换失败时车辆模型会自动换回原厂；挂 P 挡操作，整车重启可恢复原厂模型。

## 限制

- 只针对上述 `Ego/Y/Model_Y_High.tscn` + `Model_Y.gd` 的老款 Y 原包；
- 其他固件/ViewModel 分支不保证；
- 这是基于上游 F1 模型资源做的场景路径与脚本重定向，未在实车上完成最终验证。

## 签名/来源

上游项目：DooperJ/tesla-apviz-models（GPL-3.0），版权归原作者所有。
