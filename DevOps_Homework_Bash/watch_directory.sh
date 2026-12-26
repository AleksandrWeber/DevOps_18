#!/bin/bash

WATCH_DIR="$HOME/watch"

inotifywait -m -e create --format '%f' "$WATCH_DIR" | while read FILE
do
echo "New file detected: $FILE"

echo "File content:"
cat "$WATCH_DIR/$FILE"

mv "$WATCH_DIR/$FILE" "$WATCH_DIR/$FILE.back"
echo "File renamed to $FILE.back"
done


