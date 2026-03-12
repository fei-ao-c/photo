#!/bin/bash

echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║          Photo Optimizer Pro - iOS打包                    ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""

# 切换到脚本所在目录
cd "$(dirname "$0")"

# 检查node_modules
if [ ! -d "node_modules" ]; then
    echo "[错误] 请先运行 npm install 安装依赖!"
    exit 1
fi

# 检查是否在macOS上
if [[ "$OSTYPE" != "darwin"* ]]; then
    echo "[错误] iOS打包仅支持macOS!"
    exit 1
fi

echo "[*] 步骤1: 添加iOS平台..."
if [ -d "ios" ]; then
    echo "[√] iOS平台已存在"
else
    npx cap add ios
    if [ $? -ne 0 ]; then
        echo "[错误] 添加iOS平台失败!"
        exit 1
    fi
fi

echo ""
echo "[*] 步骤2: 同步资源..."
npx cap sync ios

if [ $? -ne 0 ]; then
    echo "[错误] 同步失败!"
    exit 1
fi

echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║                  同步完成!                                ║"
echo "╠══════════════════════════════════════════════════════════╣"
echo "║  正在打开Xcode...                                         ║"
echo "║                                                          ║"
echo "║  在Xcode中打包IPA:                                        ║"
echo "║  1. 选择目标设备或模拟器                                   ║"
echo "║  2. 点击运行按钮测试                                       ║"
echo "║  3. Product → Archive 打包发布                            ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""

# 打开Xcode
npx cap open ios
