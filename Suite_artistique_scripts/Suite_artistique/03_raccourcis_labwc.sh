#!/bin/bash
set -u
[ "$(id -u)" -eq 0 ] && { echo "Lancez sans sudo."; exit 1; }
mkdir -p "$HOME/.config/labwc"
if [ -f "$HOME/.config/labwc/rc.xml" ] && [ ! -f "$HOME/.config/labwc/rc.xml.bak" ]; then cp "$HOME/.config/labwc/rc.xml" "$HOME/.config/labwc/rc.xml.bak"; fi
cat > "$HOME/.config/labwc/rc.xml" <<'EOF'
<?xml version="1.0"?>
<labwc_config>
  <keyboard>
    <default />
    <keybind key="W-g"><action name="Execute"><command>gimp</command></action></keybind>
    <keybind key="W-m"><action name="Execute"><command>mtpaint</command></action></keybind>
    <keybind key="W-i"><action name="Execute"><command>inkscape</command></action></keybind>
    <keybind key="W-p"><action name="Execute"><command>pinta</command></action></keybind>
    <keybind key="W-s"><action name="Execute"><command>scribus</command></action></keybind>
    <keybind key="W-r"><action name="Execute"><command>ristretto</command></action></keybind>
    <keybind key="W-k"><action name="Execute"><command>gpick</command></action></keybind>
    <keybind key="W-c"><action name="Execute"><command>gcolor3</command></action></keybind>
    <keybind key="W-x"><action name="Execute"><command>display</command></action></keybind>
    <keybind key="W-t"><action name="Execute"><command>lxterminal</command></action></keybind>
  </keyboard>
</labwc_config>
EOF
labwc --reconfigure 2>/dev/null || true
