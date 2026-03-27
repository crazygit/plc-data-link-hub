#!/bin/sh
set -eu

cd /root/OpenPLC_v3/webserver

PROGRAM_FILE="${OPENPLC_PROGRAM_FILE:-auto_temperature.st}"
PROGRAM_NAME="${OPENPLC_PROGRAM_NAME:-Auto Temperature Demo}"
PROGRAM_DESCRIPTION="${OPENPLC_PROGRAM_DESCRIPTION:-Automatically increments %MW0 once per second and wraps from 80 back to 20}"

# Seed and compile the default OpenPLC demo program if provided by the repo.
if [ -f "/seed/openplc-programs/$PROGRAM_FILE" ]; then
  cp "/seed/openplc-programs/$PROGRAM_FILE" "/root/OpenPLC_v3/webserver/st_files/$PROGRAM_FILE"
  sqlite3 openplc.db "DELETE FROM Programs WHERE File='$PROGRAM_FILE';"
  sqlite3 openplc.db "INSERT INTO Programs (Name, Description, File, Date_upload) VALUES ('$PROGRAM_NAME', '$PROGRAM_DESCRIPTION', '$PROGRAM_FILE', strftime('%s','now'));"
  /bin/bash ./scripts/compile_program.sh "$PROGRAM_FILE"
fi

# Ensure OpenPLC boots in RUN mode and keeps Modbus/TCP enabled on the default port.
sqlite3 openplc.db "UPDATE Settings SET Value='true' WHERE Key='Start_run_mode';"
sqlite3 openplc.db "UPDATE Settings SET Value='502' WHERE Key='Modbus_port';"

python2 webserver.py &
web_pid=$!

# Wait until the runtime interactive server is reachable, then explicitly enable Modbus.
python2 - <<'PY'
import socket
import time

deadline = time.time() + 60

while time.time() < deadline:
    s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    s.settimeout(2)
    try:
        s.connect(("127.0.0.1", 43628))
        s.send("start_modbus(502)\n")
        try:
            s.recv(1000)
        except Exception:
            pass
        s.close()
        print("OpenPLC runtime is up and Modbus/TCP was enabled on port 502")
        break
    except Exception:
        time.sleep(1)
    finally:
        try:
            s.close()
        except Exception:
            pass
else:
    print("OpenPLC runtime did not expose the interactive server within 60 seconds")
PY

wait "$web_pid"
