#!/bin/bash
# 私有扩展（由 Scripts/Packages.sh 在 ./wrt 目录下 source）
# 把仓库内 files/ 覆盖层并入源码树，用于把自定义配置打进固件
if [ -d "$GITHUB_WORKSPACE/files" ]; then
	mkdir -p ./files
	cp -a "$GITHUB_WORKSPACE/files/." ./files/
	# 统一转换行尾 & 给脚本加执行位
	find ./files -type f -exec dos2unix {} \; 2>/dev/null
	chmod +x ./files/etc/init.d/* ./files/etc/uci-defaults/* ./files/usr/bin/*.sh 2>/dev/null
fi
