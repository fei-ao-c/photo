#!/usr/bin/env python3
"""
简单的HTTP服务器，用于本地测试PWA
使用方法: python server.py
然后在浏览器打开 http://localhost:8000
"""

import http.server
import socketserver
import os
import sys

PORT = 8000

# 切换到脚本所在目录
os.chdir(os.path.dirname(os.path.abspath(__file__)) or '.')

class Handler(http.server.SimpleHTTPRequestHandler):
    """自定义处理器，添加必要的MIME类型"""
    
    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
    
    def end_headers(self):
        # 添加PWA必要的头
        self.send_header('Cache-Control', 'no-cache, no-store, must-revalidate')
        self.send_header('Access-Control-Allow-Origin', '*')
        super().end_headers()
    
    extensions_map = {
        '': 'application/octet-stream',
        '.html': 'text/html',
        '.css': 'text/css',
        '.js': 'application/javascript',
        '.json': 'application/json',
        '.png': 'image/png',
        '.jpg': 'image/jpeg',
        '.svg': 'image/svg+xml',
        '.ico': 'image/x-icon',
        '.webmanifest': 'application/manifest+json',
    }

def main():
    with socketserver.TCPServer(("", PORT), Handler) as httpd:
        print(f"""
╔══════════════════════════════════════════════════════════╗
║         Photo Optimizer Pro - 本地服务器                  ║
╠══════════════════════════════════════════════════════════╣
║  服务器已启动!                                            ║
║                                                          ║
║  电脑访问: http://localhost:{PORT}                         ║
║  手机访问: http://<你的IP地址>:{PORT}                      ║
║                                                          ║
║  提示:                                                    ║
║  1. 确保手机和电脑在同一WiFi网络                           ║
║  2. 在手机浏览器打开上面的地址                             ║
║  3. 点击"添加到主屏幕"即可安装APP                          ║
║  4. 安装后可离线使用                                       ║
║                                                          ║
║  按 Ctrl+C 停止服务器                                     ║
╚══════════════════════════════════════════════════════════╝
        """)
        try:
            httpd.serve_forever()
        except KeyboardInterrupt:
            print("\n服务器已停止")
            sys.exit(0)

if __name__ == "__main__":
    main()
