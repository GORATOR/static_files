#!/bin/bash

rm -f thumb*.png
for f in *.png; do
  ffmpeg -i "$f" -vf "scale=300:300:force_original_aspect_ratio=decrease" "thumb_$f"
done