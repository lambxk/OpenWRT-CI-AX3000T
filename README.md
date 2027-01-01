# OpenWRT-CI-AX3000T

小米 AX3000T（MT7981 / mediatek filogic）ImmortalWrt 云编译仓库，**旁路由模式**。

- 上游源码：https://github.com/VIKINGYFY/immortalwrt （分支 `owrt`）
- 工作流：`MTK-ALL`（手动触发 `workflow_dispatch`），只编 `xiaomi_mi-router-ax3000t-stock` 与 `xiaomi_mi-router-ax3000t-ubootmod` 两个设备
- 默认参数（在 `Scripts/Settings.sh` 顶部覆盖）：LAN `10.10.0.100/16`、主机名 `AX3000T`、WiFi `YY` / `123456787`

## 旁路由默认配置

首次开机由 `files/etc/uci-defaults/90-ax3000t-bypass` 写入：

- LAN 静态 `10.10.0.100/16`，网关/DNS `10.10.0.1`（主路由）
- 关闭 LAN DHCP / DHCPv6 / RA（IP 由主路由分配）
- `wan` 口并入 `br-lan`（4 个网口都当 LAN），删除 `wan` 接口

刷机后管理地址：http://10.10.0.100
