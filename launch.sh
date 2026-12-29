#!/bin/sh
set -eu
[ -s /work/practice.odt ] || cp /starter.odt /work/practice.odt
rm -f '/work/.~lock.practice.odt#'
key=$(python3 -c 'import secrets;print(secrets.token_hex(4))')
echo "window.writerKey='$key'" > /usr/share/novnc/session.js
Xvfb :99 -screen 0 1152x720x24 -nolisten tcp &
until xdpyinfo >/dev/null 2>&1; do sleep .2; done
openbox >/tmp/wm.log 2>&1 &
x11vnc -display :99 -forever -shared -localhost -rfbport 5900 -passwd "$key" -quiet &
(while true; do libreoffice -env:UserInstallation=file:///tmp/questprofile --norestore --nologo --nofirststartwizard --writer /work/practice.odt; sleep 2; done) &
exec websockify --web /usr/share/novnc "${PORT:-6080}" 127.0.0.1:5900
