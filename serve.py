#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""TFT 混音台本地服务：支持 HTTP Range 的静态服务器。

Python 自带的 http.server 不支持 Range 请求，浏览器无法对音频做
seek，会导致合拍播放时无法对齐拍点。本脚本实现了单区间 Range，
保证合拍引擎的硬定位与相位锁在 http 模式下正常工作。

用法：python serve.py [端口]   默认 8765，仅监听 127.0.0.1
"""
import os
import re
import sys
from http.server import ThreadingHTTPServer, SimpleHTTPRequestHandler

ROOT = os.path.dirname(os.path.abspath(__file__))
RANGE_RE = re.compile(r"bytes=(\d*)-(\d*)")


class RangeHandler(SimpleHTTPRequestHandler):
    def __init__(self, *a, **kw):
        super().__init__(*a, directory=ROOT, **kw)

    def log_message(self, fmt, *args):  # 安静模式，避免刷屏
        pass

    def guess_type(self, path):
        p = str(path).lower()
        if p.endswith(".mp3"):
            return "audio/mpeg"
        if p.endswith(".m4a"):
            return "audio/mp4"
        if p.endswith(".wav"):
            return "audio/wav"
        if p.endswith(".ogg"):
            return "audio/ogg"
        return super().guess_type(path)

    def end_headers(self):
        self.send_header("Accept-Ranges", "bytes")
        self.send_header("Cache-Control", "no-store")
        super().end_headers()

    def send_head(self):
        rng = self.headers.get("Range")
        if not rng:
            return super().send_head()
        m = RANGE_RE.match(rng.strip())
        if not m:
            return super().send_head()

        path = self.translate_path(self.path)
        if os.path.isdir(path):
            return super().send_head()
        try:
            f = open(path, "rb")
        except OSError:
            self.send_error(404, "File not found")
            return None

        size = os.fstat(f.fileno()).st_size
        start_s, end_s = m.group(1), m.group(2)
        if start_s == "":
            # bytes=-N 取末尾 N 字节
            length = int(end_s or 0)
            start = max(0, size - length)
            end = size - 1
        else:
            start = int(start_s)
            end = int(end_s) if end_s else size - 1
        end = min(end, size - 1)
        if start > end or start >= size:
            f.close()
            self.send_response(416)
            self.send_header("Content-Range", "bytes */%d" % size)
            self.send_header("Content-Length", "0")
            self.end_headers()
            return None

        length = end - start + 1
        f.seek(start)
        self.send_response(206)
        self.send_header("Content-Type", self.guess_type(path))
        self.send_header("Content-Range", "bytes %d-%d/%d" % (start, end, size))
        self.send_header("Content-Length", str(length))
        self.send_header("Last-Modified", self.date_time_string(os.fstat(f.fileno()).st_mtime))
        self.end_headers()
        self._range_remain = length
        return _LimitedFile(f, length)


class _LimitedFile:
    """只读取指定长度的文件包装，供 copyfile 使用。"""

    def __init__(self, f, remaining):
        self.f = f
        self.remaining = remaining

    def read(self, n=-1):
        if self.remaining <= 0:
            return b""
        if n is None or n < 0 or n > self.remaining:
            n = self.remaining
        data = self.f.read(n)
        self.remaining -= len(data)
        return data

    def close(self):
        self.f.close()


def main():
    port = 8765
    if len(sys.argv) > 1:
        try:
            port = int(sys.argv[1])
        except ValueError:
            pass
    srv = ThreadingHTTPServer(("127.0.0.1", port), RangeHandler)
    print("TFT 混音台服务已启动： http://127.0.0.1:%d/index.html" % port)
    print("目录：%s" % ROOT)
    print("支持 Range 请求（合拍 seek 必需）。按 Ctrl+C 停止。")
    try:
        srv.serve_forever()
    except KeyboardInterrupt:
        print("\n已停止。")
    finally:
        srv.server_close()


if __name__ == "__main__":
    main()
