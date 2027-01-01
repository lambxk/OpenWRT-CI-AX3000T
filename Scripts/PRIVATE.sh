#!/bin/bash
# 私有扩展（由 Scripts/Packages.sh 在 ./wrt 目录下 source）
# 把仓库内 files/ 覆盖层并入源码树，用于把自定义配置打进固件
if [ -d "$GITHUB_WORKSPACE/files" ]; then
	mkdir -p ./files
	cp -a "$GITHUB_WORKSPACE/files/." ./files/
	find ./files -type f -exec dos2unix {} \; 2>/dev/null
	# 给脚本加执行位（只处理确实存在的文件，避免 chmod 找不到文件返回非 0）
	find ./files -type f \( -path '*/etc/init.d/*' -o -path '*/etc/uci-defaults/*' -o -path '*/usr/bin/*' \) -exec chmod +x {} + 2>/dev/null
fi
true
