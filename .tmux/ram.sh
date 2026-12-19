#!/usr/bin/env bash

awk '
  /^MemTotal:/ { total_kb = $2 }
  /^MemAvailable:/ { available_kb = $2 }
  END { printf "%.2f GB\n", (total_kb - available_kb) / 1048576 }
' /proc/meminfo
