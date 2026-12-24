# kitty geninclude: per-machine font size (everything else in kitty.conf is shared).
import socket
SIZES = {"tau-ceti": 9.0, "pollux": 9.0}
print(f"font_size {SIZES.get(socket.gethostname().split('.')[0], 9.0)}")
