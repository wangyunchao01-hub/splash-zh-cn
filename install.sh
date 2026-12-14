#!/bin/bash
# Splash 1.8.1 简体中文界面。仅构建独立副本，保留原应用。
set -euo pipefail
die() { printf '安装中止：%s\n' "$*" >&2; exit 1; }
here="$(cd "$(dirname "$0")" && pwd -P)"
patchfile="$here/Splash-1.8.1-zh-Hans.patch"
rev=2589261feaeb32d6b50e64ae95ca90ea1c9f4e4d
digest=05570c56da2edfa0dedab2cede10c105683d8d76dbdf3c3bc4269443e7de5e08
orig="${1:-/Applications/Splash.app}"
dest="${2:-$HOME/Applications}"
target="$dest/Splash 中文.app"
[[ $# -le 2 && "$orig" = /* && "$dest" = /* ]] || die '用法：bash install.sh [原版应用绝对路径] [输出目录绝对路径]'
[[ "$(uname -s)" = Darwin && "$(uname -m)" = arm64 ]] || die '请在 Apple 芯片的 Mac 上，用原生终端运行。'
[[ "$EUID" != 0 ]] || die '请用普通用户运行，无需 sudo。'
[[ ! -e "$target" && ! -L "$target" ]] || die "已存在 ${target}，请先移走旧副本或换一个输出目录。"
info="$orig/Contents/Info.plist"
[[ -f "$info" ]] || die "找不到 ${orig}，请先安装官方 Splash 1.8.1。"
getinfo() { /usr/bin/plutil -extract "$1" raw -o - "$info"; }
[[ "$(getinfo CFBundleIdentifier)" = ai.inco.splash && "$(getinfo CFBundleShortVersionString)" = 1.8.1 && "$(getinfo CFBundleVersion)" = 1725 ]] || die '仅支持官方 Splash 1.8.1（1725）。'
/usr/bin/codesign --verify --strict --deep -R='anchor apple generic and identifier "ai.inco.splash" and certificate leaf[subject.OU] = "469L22547Q"' "$orig" || die '原版签名未通过验证。'
[[ -f "$patchfile" && "$(shasum -a 256 "$patchfile" | awk '{print $1}')" = "$digest" ]] || die '补丁缺失或校验失败，请重新下载完整压缩包。'
xcrun --find swift >/dev/null && xcrun --find git >/dev/null || die '请先准备 Xcode 和 Git。'
mkdir -p "$dest"
work="$(mktemp -d "$dest/.splash-zh.XXXXXXXX")"
cleanup() { if [[ -n "$work" && -d "$work" ]]; then rm -rf -- "$work"; fi; }
trap cleanup EXIT
trap 'exit 130' INT TERM HUP
printf '%s\n' '1/4  下载并核对官方源码'
git clone --quiet --depth 1 --branch 1.8.1 https://github.com/incoai/splash.git "$work/src"
cd "$work/src"
[[ "$(git rev-parse HEAD)" = "$rev" ]] || die '官方源码提交与此补丁不匹配。'
git apply --check "$patchfile"
git apply "$patchfile"
git diff --check
printf '%s\n' '2/4  编译中文桌面端，首次需要下载 Swift 依赖'
(cd app && xcrun swift build --build-system native -c release --jobs 3 --only-use-versions-from-resolved-file)
printf '%s\n' '3/4  制作独立中文副本'
bundle="$work/Splash 中文.app"
base="$bundle/Contents"
/usr/bin/ditto "$orig" "$bundle"
cp app/.build/release/Splash "$base/MacOS/Splash"
/usr/bin/ditto app/Sources/Splash/Transcript "$base/Resources/Splash_Splash.bundle/Transcript"
cp server/chat.html "$base/Resources/splash/server/chat.html"
cp install/suggested-models.tsv "$base/Resources/splash/install/suggested-models.tsv"
cp "$here/NOTICE" "$base/Resources/Splash-zh-Hans-NOTICE.txt"
/usr/bin/plutil -replace CFBundleDisplayName -string 'Splash 中文' "$base/Info.plist"
/usr/bin/plutil -insert CFBundleDevelopmentRegion -string zh-Hans "$base/Info.plist"
/usr/bin/plutil -insert CFBundleLocalizations -json '["zh-Hans"]' "$base/Info.plist"
printf '%s\n' '4/4  本地签名并验证'
/usr/bin/codesign --force --sign - --timestamp=none "$bundle"
/usr/bin/codesign --verify --deep --strict "$bundle"
cd "$here"
[[ ! -e "$target" && ! -L "$target" ]] || die '输出位置已有同名文件，未覆盖。'
mv -n "$bundle" "$target"
[[ ! -e "$bundle" ]] || die '未能移入目标位置。'
printf '已安装到 %s\n请等推理和下载完成后退出原版，再打开中文版。\n' "$target"
