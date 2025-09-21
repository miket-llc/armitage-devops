#!/bin/bash

# Install required packages
if ! command -v xbindkeys &> /dev/null || ! command -v xdotool &> /dev/null; then
    sudo apt-get install -y xbindkeys xdotool
fi

# Create xbindkeys config
cat > ~/.xbindkeysrc << 'EOF'
# Right tilt -> Right arrow
"xdotool key Right"
  b:6

# Left tilt -> Left arrow
"xdotool key Left"
  b:7
EOF

# Create autostart entries
mkdir -p ~/.config/autostart

# Keyboard rate settings
cat > ~/.config/autostart/keyboard-rate.desktop << 'EOF'
[Desktop Entry]
Type=Application
Name=Keyboard Rate
Exec=xset r rate 500 5
Hidden=false
X-GNOME-Autostart-enabled=true
EOF

# xbindkeys autostart
cat > ~/.config/autostart/xbindkeys.desktop << 'EOF'
[Desktop Entry]
Type=Application
Name=XBindKeys
Exec=xbindkeys -f ~/.xbindkeysrc
Hidden=false
X-GNOME-Autostart-enabled=true
EOF

# Apply settings immediately
xset r rate 500 5
killall xbindkeys 2>/dev/null
xbindkeys -p

echo "Razer Basilisk tilt wheel mapping configured."
echo "Wheel tilt left/right will send left/right arrow keys"
echo "Keyboard repeat: 500ms delay, 5 repeats/second"