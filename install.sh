sudo rm -f /etc/apt/sources.list.d/yarn.list
sudo apt-get update

pip install --break-system-packages --quiet \
  pyautogui \
  pillow \
  mss \
  pynput \
  openai \
  flask \
  fastapi \
  uvicorn \
  pydantic \
  loguru \
  python-dotenv \
  requests \
  opencv-python-headless \
  numpy

sudo apt-get update && sudo apt-get install -y \
  xvfb \
  x11vnc \
  fluxbox \
  novnc \
  websockify \
  python3-websockify \
  libasound2t64 \
  && echo "DONE"

  export DISPLAY=:1

  Xvfb :1 -screen 0 1280x800x24 &
  sleep 2
  fluxbox &
  sleep 1
  x11vnc -display :1 -forever -nopw -quiet &
  sleep 1
  websockify --web=/usr/share/novnc 6080 localhost:5900 &
  echo "Desktop running — forward port 6080"

  sudo apt-get install -y xterm lxterminal
  DISPLAY=:1 lxterminal &

  rm -f firefox.tar.bz2

  wget "https://download.mozilla.org/?product=firefox-latest&os=linux64" -O firefox.tar.xz

  tar -xJf firefox.tar.xz

  sudo rm -rf /opt/firefox
  sudo mv firefox /opt/firefox

  sudo ln -sf /opt/firefox/firefox /usr/local/bin/firefox
  DISPLAY=:1 firefox &
