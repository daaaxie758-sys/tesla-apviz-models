# tesla-apviz-models（老款 Model Y / Intel MCU2 适配）v2

基于 [DooperJ/tesla-apviz-models](https://github.com/DooperJ/tesla-apviz-models) 的 F1 RB22 / SF-26 F1 自车模型，
按老款 Model Y（Intel Atom MCU2）的 `Ego/Y/Model_Y_High.tscn` + `Model_Y.gd` 适配。

## 适配依据（来自实车日志）

- 车型：`load_ego:MODEL_Y`
- 自车场景：`res://Ego/Y/Model_Y_High.tscn`
- 原厂包 SHA-256：`de19bdb307f9d75a5684745602d7da0356d2a789592e6d827d0462460f74bcce`（2026.26.200.11）
- 原厂场景节点数 152、根属性 90，`local_dir = "Ego/Y"`，`wheel_type = 5`

## 与原版的区别

- 以 DooperJ 的 F1 场景为骨架，根脚本引用改为 `mobile/scripts/Vehicles/Model_Y.gd`；
- 根属性 `local_dir` 改为 `Ego/Y`，`wheel_type` 改为 `5`；
- 补齐老款 Y 的根属性：`max_skin_alpha`、`charge_cap_right_original_path`、`charge_cap_right_global_path`、`brake_lights_trunk_global_path`；
- 添加三个不可见占位节点（`Charge_Cap_Right`、`Charge_Cap_Right_GLOBAL`、`Brake_Lights_Center_GLOBAL`），避免 `Model_Y.gd` 找节点报错；
- `requires.cars = ["MODEL_Y"]`，`base_sha256` 只保留上述原厂包哈希；
- 模型 ID `rb22` / `sf26`，版本 `1.4-y-old` / `1.2-y-old`。

## 使用

1. 把本仓库上传到公开 GitHub 仓库（或把补丁覆盖到 DooperJ 仓库的 fork）；
2. 车机「车辆模型」→ 订阅 → 添加你的仓库链接 → 信任；
3. 模型页下载 `F1 RB22（老款 Model Y）` / `F1 SF-26（老款 Model Y）`；
4. 挂 P 挡点使用。

## 限制

- 仅针对 `Ego/Y/Model_Y_High.tscn` + `Model_Y.gd` 的老款 Y（2026.26.200.11 原包）；
- 基于老款 Y 实车日志与原厂场景对比生成，尚未在车机上完成最终验证；
- 切换失败时车辆模型会自动回退原厂；整车重启也会恢复原厂模型。

上游项目：DooperJ/tesla-apviz-models（GPL-3.0），版权归原作者所有。
