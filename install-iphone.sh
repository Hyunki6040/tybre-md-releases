#!/bin/bash
# Install the Tybre phone app on an iPhone connected by cable (#158).
#   bash -c "$(curl -fsSL https://raw.githubusercontent.com/Hyunki6040/tybre-md-releases/main/install-iphone.sh)" tybre ko
# Signing is done by xtool (open source, MIT): the Apple ID and password are
# typed into it and go to Apple. This script never reads them.
set -euo pipefail

# Both lines are written by scripts/release-mobile.cjs.
APP_VERSION="1.0.0"
APP_SHA256="68c261d8fed1dc76f090da1769bfba037bf7e23d166d38aa63ba57ea6dd29402"
IPA_URL="https://github.com/Hyunki6040/tybre-md-releases/releases/download/mobile/Tybre-$APP_VERSION.ipa"
XTOOL_VERSION="1.27.0"
XTOOL_BASE="https://github.com/xtool-org/xtool/releases/download/$XTOOL_VERSION"
TOOLS="$HOME/.tybre/tools/xtool-$XTOOL_VERSION"

case "${1:-en}" in
  ko)
    M_TOOL="설치 도구(xtool)를 내려받는 중"
    M_BAD="내려받은 파일이 원본과 달라 멈췄어요. 잠시 후 다시 해 주세요."
    M_APP="Tybre 앱을 내려받는 중"
    M_PHONE="iPhone을 케이블로 연결하고 잠금을 풀어 주세요. '이 컴퓨터를 신뢰'를 물으면 '신뢰'를 눌러요."
    M_LOGIN="Apple ID로 로그인해요. 비밀번호는 Apple에만 전달되고 Tybre는 볼 수 없어요. 입력하는 동안 화면에는 아무것도 안 보여요."
    M_CERT="'certificates must be revoked'를 물으면: 이 Apple ID로 다른 앱을 만들고 있다면 no, 아니면 yes를 입력해요."
    M_DONE="설치했어요. iPhone에서 두 가지만 더 하면 열려요."
    M_DEV="설정 > 개인정보 보호 및 보안 > 개발자 모드 켜기 (iPhone이 다시 시작돼요)"
    M_TRUST="설정 > 일반 > VPN 및 기기 관리에서 내 Apple ID를 눌러 신뢰"
    M_WEEK="무료 Apple ID로 설치한 앱은 7일 뒤 열리지 않아요. 같은 방법으로 다시 설치하면 내용은 그대로 있어요."
    M_FAIL="설치하지 못했어요. 바로 위에 이유가 나와 있어요. 자주 있는 경우:"
    M_F1="iPhone 잠금이 걸려 있거나 케이블이 빠짐: 풀고 다시 실행"
    M_F2="무료 Apple ID는 이렇게 설치한 앱을 3개까지만 둘 수 있음: 하나를 지우고 다시 실행"
    M_F3="로그인이 만료됨: 아래를 실행한 뒤 다시 설치"
    M_OS="iPhone 설치는 Mac이나 Linux PC에서 할 수 있어요."
    M_NET="내려받지 못했어요. 인터넷 연결을 확인하고 다시 해 주세요." ;;
  es)
    M_TOOL="Descargando la herramienta de instalación (xtool)"
    M_BAD="El archivo descargado no coincide con el original. Inténtalo de nuevo más tarde."
    M_APP="Descargando la app de Tybre"
    M_PHONE="Conecta el iPhone con el cable y desbloquéalo. Si pregunta si confías en este ordenador, toca Confiar."
    M_LOGIN="Inicia sesión con tu Apple ID. La contraseña solo va a Apple; Tybre no la ve. No se muestra nada mientras escribes."
    M_CERT="Si aparece 'certificates must be revoked': escribe no si desarrollas otras apps con este Apple ID; si no, yes."
    M_DONE="Instalada. Faltan dos pasos en el iPhone para abrirla."
    M_DEV="Ajustes > Privacidad y seguridad > Modo de desarrollador (el iPhone se reinicia)"
    M_TRUST="Ajustes > General > VPN y gestión de dispositivos: toca tu Apple ID y confía"
    M_WEEK="Con un Apple ID gratuito la app deja de abrirse a los 7 días. Vuelve a instalarla igual; tus datos se conservan."
    M_FAIL="No se pudo instalar. El motivo aparece justo arriba. Casos frecuentes:"
    M_F1="iPhone bloqueado o cable suelto: desbloquéalo y vuelve a ejecutar"
    M_F2="Un Apple ID gratuito admite 3 apps instaladas así: borra una y vuelve a ejecutar"
    M_F3="Sesión caducada: ejecuta esto y vuelve a instalar"
    M_OS="La instalación en iPhone necesita un Mac o un PC con Linux."
    M_NET="No se pudo descargar. Revisa tu conexión e inténtalo de nuevo." ;;
  zh)
    M_TOOL="正在下载安装工具 (xtool)"
    M_BAD="下载的文件与原文件不一致，已停止。请稍后重试。"
    M_APP="正在下载 Tybre 应用"
    M_PHONE="请用数据线连接 iPhone 并解锁。如果询问是否信任此电脑，请点“信任”。"
    M_LOGIN="请登录 Apple ID。密码只会发送给 Apple，Tybre 看不到。输入时屏幕上不会显示任何字符。"
    M_CERT="如果提示 'certificates must be revoked'：若你用这个 Apple ID 开发其他应用，请输入 no，否则输入 yes。"
    M_DONE="安装完成。还需在 iPhone 上完成两步才能打开。"
    M_DEV="设置 > 隐私与安全性 > 打开开发者模式（iPhone 会重启）"
    M_TRUST="设置 > 通用 > VPN 与设备管理，点击你的 Apple ID 并信任"
    M_WEEK="使用免费 Apple ID 安装的应用 7 天后将无法打开。用同样方法重新安装即可，内容会保留。"
    M_FAIL="安装失败，原因显示在上方。常见情况："
    M_F1="iPhone 已锁定或数据线松动：解锁后重新运行"
    M_F2="免费 Apple ID 最多只能保留 3 个这样安装的应用：删除一个后重新运行"
    M_F3="登录已过期：运行下面的命令后重新安装"
    M_OS="安装到 iPhone 需要 Mac 或 Linux 电脑。"
    M_NET="下载失败。请检查网络后重试。" ;;
  *)
    M_TOOL="Downloading the install tool (xtool)"
    M_BAD="The downloaded file does not match the original, so this stopped. Please try again later."
    M_APP="Downloading the Tybre app"
    M_PHONE="Connect the iPhone by cable and unlock it. If it asks whether to trust this computer, tap Trust."
    M_LOGIN="Sign in with your Apple ID. The password goes only to Apple; Tybre never sees it. Nothing is shown while you type it."
    M_CERT="If it says 'certificates must be revoked': answer no if you build other apps with this Apple ID, otherwise yes."
    M_DONE="Installed. Two more steps on the iPhone and it opens."
    M_DEV="Settings > Privacy & Security > Developer Mode on (the iPhone restarts)"
    M_TRUST="Settings > General > VPN & Device Management: tap your Apple ID and trust it"
    M_WEEK="With a free Apple ID the app stops opening after 7 days. Install it again the same way; your data stays."
    M_FAIL="It could not be installed. The reason is shown just above. Common cases:"
    M_F1="iPhone locked or cable loose: unlock it and run this again"
    M_F2="A free Apple ID can keep 3 apps installed this way: remove one and run this again"
    M_F3="Sign-in expired: run this, then install again"
    M_OS="Installing on an iPhone needs a Mac or a Linux PC."
    M_NET="The download failed. Check your connection and try again." ;;
esac

say()  { printf '\n\033[1m%s\033[0m\n' "$*"; }
item() { printf '  - %s\n' "$*"; }
die()  { printf '\n\033[31m%s\033[0m\n' "$*" >&2; exit 1; }

WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT

fetch() { curl -fL --progress-bar -o "$2" "$1" || die "$M_NET"; }

# $1 file, $2 expected sha256
verify() {
  local got
  if command -v shasum >/dev/null; then got=$(shasum -a 256 "$1"); else got=$(sha256sum "$1"); fi
  [ "${got%% *}" = "$2" ] || die "$M_BAD"
}

find_xtool() {
  XTOOL=$(command -v xtool || true)
  [ -n "$XTOOL" ] && return
  case "$(uname -s)" in
    Darwin)
      XTOOL="$TOOLS/xtool.app/Contents/Resources/bin/xtool"
      [ -x "$XTOOL" ] && return
      say "$M_TOOL"
      fetch "$XTOOL_BASE/xtool.app.zip" "$WORK/xtool.zip"
      verify "$WORK/xtool.zip" cdb817bb7cb68dc625c077373ade66ba9e8b19bf42c511d82494a67de12091b3
      mkdir -p "$TOOLS"
      ditto -xk "$WORK/xtool.zip" "$TOOLS" ;;
    Linux)
      XTOOL="$TOOLS/xtool"
      export APPIMAGE_EXTRACT_AND_RUN=1 # works without FUSE
      [ -x "$XTOOL" ] && return
      local arch sum
      arch=$(uname -m)
      case "$arch" in
        x86_64) sum=7cab2f13ae19225909b64b3a82db4018f360ce54dd75f59de6865e64ea025ef3 ;;
        aarch64) sum=61cc885a6c7bf89850f7a3d16713da3a772afa06a091cf381b94d15bdfb5ce33 ;;
        *) die "$M_OS" ;;
      esac
      say "$M_TOOL"
      fetch "$XTOOL_BASE/xtool-$arch.AppImage" "$WORK/xtool"
      verify "$WORK/xtool" "$sum"
      mkdir -p "$TOOLS"
      install -m 755 "$WORK/xtool" "$XTOOL" ;;
    *) die "$M_OS" ;;
  esac
}

find_xtool

say "$M_APP"
fetch "$IPA_URL" "$WORK/Tybre.ipa"
verify "$WORK/Tybre.ipa" "$APP_SHA256"

if ! AUTH=$("$XTOOL" auth status 2>&1) || grep -qi "logged out" <<<"$AUTH"; then
  say "$M_LOGIN"
  "$XTOOL" auth login -m password || die "$M_FAIL"
fi

say "$M_PHONE"
item "$M_CERT"
if "$XTOOL" install --usb "$WORK/Tybre.ipa"; then
  say "$M_DONE"
  item "$M_DEV"
  item "$M_TRUST"
  printf '\n%s\n' "$M_WEEK"
else
  say "$M_FAIL"
  item "$M_F1"
  item "$M_F2"
  item "$M_F3"
  printf '      "%s" auth logout; "%s" auth login -m password\n' "$XTOOL" "$XTOOL"
  exit 1
fi
