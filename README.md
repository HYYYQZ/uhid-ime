# UHID 键盘输入法自动切换

适用于 Magisk 和 KernelSU。已在小米 15 上用 KernelSU 和 scrcpy 实测通过。

| 键盘状态 | 默认输入法 |
| --- | --- |
| 接入 UHID 字母键盘 | Gboard |
| 最后一把 UHID 字母键盘断开 | 讯飞输入法小米版 |

开机时检查一次，之后监听 /dev/input 的设备增删。仅接入鼠标不会触发切换。模块按 UHID 路径和字母键位识别设备，不限定 scrcpy。键盘状态未变时保留手动选择。

## 安装

先在系统设置中启用两款输入法。从 Releases 下载 UHID-IME-v1.0.0.zip，在模块管理器中安装后重启。GitHub 自动生成的源码压缩包多一层目录，无法直接刷入。

## 自定义

执行 `adb shell ime list -s` 查看已启用的输入法 ID。用 root 权限编辑 `/data/adb/modules/uhid_ime/config.conf`，保存后重启。升级时保留现有配置。

```ini
CONNECTED=com.google.android.inputmethod.latin/com.android.inputmethod.latin.LatinIME
DISCONNECTED=com.iflytek.inputmethod.miui/.FlyIME
```

目标输入法未启用时保留当前输入法。用 `adb logcat -s UHID-IME` 查看切换记录。
