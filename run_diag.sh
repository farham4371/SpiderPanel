#!/bin/sh
# Diagnostic launcher: run the panel, capture its output, then serve the log on $PORT if the panel exits.
python app.py > /tmp/app.log 2>&1
echo "APP_EXITED:$?" >> /tmp/app.log
exec python -m http.server "$PORT" --directory /tmp
