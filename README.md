# 专用 TWRP 11 设备树 — TCL TAB 10s (9080G) / 松鼠Ai Y1 (9080X / odin)

本仓库为 **TCL TAB 10s 4G (`9080G`) / 松鼠Ai 智能学习平板 Y1 (`9080X` / `SQAIPAD-Y1`)** 专用的 TWRP 11（Android 11 / `twrp-11`）完整设备树，已集成原厂 `8J16` 实机提取的内核、DTB、Recovery DTBO 及硬件参数。

## 硬件与适配参数（实机提取核验）

| 项目 | 参数 |
| --- | --- |
| 机型 / 代号 | TCL TAB 10s (`9080G`) / 松鼠Ai Y1 (`9080X`) / `odin` |
| SoC 平台 | MediaTek MT6765 / MT8768T (Helio P35/G35, ARM64) |
| 内核版本 | Linux 4.19.127（内置 `8J16` 原厂 `Image.gz` + `dtb` + `recovery_dtbo`） |
| 屏幕与触控 | 1200×1920 竖屏（AUO HX8279D `mtkfb`、`RGBX_8888`）+ 敦泰 `fts_ts` 触控 |
| 分区架构 | 非 A/B，Android 11 动态分区 `super`（6.02 GiB，组名 `main`：`system/vendor/product/odm/oem/preload`） |
| `recovery` 分区上限 | `33,554,432` 字节（32 MB，`0x2000000`） |
| 默认语言 | 简体中文（`zh_CN`，含多语言切换） |
| 内置特色功能 | `fastbootd`、MTP + Root ADB、MicroSD / USB OTG、关键分区（`nvram`/`proinfo`）备份、内置 `check_emmc` 字库健康体检命令 |

---

## 一键云编译教程（无需本地 Linux，完全免费）

1. 在 GitHub 上新建一个仓库（例如 `android_device_tcl_odin`，公开或私有均可）。
2. 将本目录 [android_device_tcl_odin](./) 里的全部文件（包含隐藏目录 `.github/workflows/build_twrp.yml`）上传/推送到该仓库的 `main` 分支。
3. 打开仓库页面的 **Actions** 标签 → 左侧选择 **Build TWRP 11 for TCL 9080G / 9080X (odin)** → 点击右侧 **Run workflow**。
4. 等待约 **20~35 分钟**编译完成，在最下方 **Artifacts** 中下载 `TWRP-odin-9080G-9080X.zip`，解压即可得到编译好的 `TWRP-3.7-odin-9080G-9080X-xxxxxxxx.img`（自动校验确保 ≤ 32 MB）。

---

## 刷入与进入方法（需已解锁 Bootloader 并关闭 vbmeta 校验）

### 方式 1：通过 `fastbootd` 刷入（推荐）
在原厂 Recovery 里选 **`Enter fastboot`** 进入 `fastbootd`，插电脑 **USB 2.0 接口**，运行：
```cmd
fastboot flash recovery TWRP-3.7-odin-9080G-9080X-xxxxxxxx.img
fastboot reboot recovery
```

### 方式 2：通过刷机匣 / SP Flash Tool 刷入
仅勾选 **`recovery`** 分区（起始地址 `0x1000000`，长度 `0x2000000`），选择编译出的 TWRP 镜像单独写入即可。

---

## 内置 eMMC 字库体检命令（`check_emmc`）

进入 TWRP 后，点击 **高级 → 终端命令**（或电脑端执行 `adb shell`），直接输入：
```sh
check_emmc
```
即可一次性输出：
- eMMC 型号、厂商 ID、CID 与总容量；
- JEDEC `life_time`（闪存寿命磨损度：`0x01`=0~10%，`0x0a`=90~100%，`0x0b`=已超寿）；
- JEDEC `pre_eol_info`（预留替换块预警：`0x01`=正常，`0x02`=警告，`0x03`=危急/将报废）；
- 内核 `dmesg` 中的所有 `mmc0` / `I/O error` 报错；
- `super` 分区 64 MB 实测顺序读取速度。
