#!/bin/bash

# Usage: ./mogrify.sh [dir]   (defaults to "content")
DIR="${1:-content}"

find "$DIR" -type f \( -iname "*.jpg" -o -iname "*.jpeg" \) -exec sh -c '
  for f do
    case "$(file -b --mime-type "$f")" in
      image/jpeg) mogrify -strip -resize "1600x1600>" -interlace Plane -quality 80 "$f" ;;
      *) echo "mogrify.sh: skipping non-JPEG file: $f" >&2 ;;
    esac
  done
' _ {} +

# find "$DIR": starts in the given directory (default: "content")
# -type f: only files
# -iname "*.jpg": case-insensitive match for .jpg or .jpeg
# file --mime-type: skip files that are not really JPEGs (e.g. XML/SVG renamed to .jpg)
# mogrify ... "$f": modifies each file in-place
# -strip: removes metadata
# -resize "1600x1600>": shrink only if larger than 1600x1600
# -interlace Plane: makes it load progressively
# -quality 80: compresses
