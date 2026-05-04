#!/bin/bash
# Djibril Tracking — Start script
# Usage: bash start.sh [--debug]

cd "$(dirname "$0")"

PORT=8765
VENV="$HOME/.hermes-venv/bin/python"

echo "🔥 Djibril Tracking — http://localhost:$PORT"
echo "   Élève : http://localhost:$PORT"
echo "   Coach : http://localhost:$PORT/coach"
echo ""

# Kill existing
lsof -ti :$PORT | xargs kill -9 2>/dev/null

# Symlink DB
mkdir -p data
if [ ! -f data/tracking.db ]; then
    SRC="$HOME/agence-ia/tracking/tracking.db"
    if [ -f "$SRC" ]; then
        ln -sf "$SRC" data/tracking.db
        echo "🔗 DB linked: $SRC → data/tracking.db"
    fi
fi

# Start
if [ "$1" = "--debug" ]; then
    exec "$VENV" server.py
else
    "$VENV" server.py &
    sleep 2
    echo "✅ Running on port $PORT (PID $!)"
    if command -v open &>/dev/null; then
        open "http://localhost:$PORT"
    fi
fi
