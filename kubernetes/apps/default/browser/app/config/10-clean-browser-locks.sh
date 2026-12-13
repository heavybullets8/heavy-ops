#!/usr/bin/env bash
rm -f /config/brave-profile/Singleton*
if [ -f /etc/xdg/labwc/menu.xml ] && [ -n "$${BRAVE_CLI:-}" ]; then
  sed -i "s|<command>/usr/bin/wrapped-brave</command>|<command>/usr/bin/wrapped-brave $${BRAVE_CLI}</command>|g" /etc/xdg/labwc/menu.xml
fi
