#!/usr/bin/env bash

first_sample=$(head -n1 /proc/stat)
sleep 0.5
second_sample=$(head -n1 /proc/stat)

echo "$first_sample
$second_sample" | awk '
  {
    total = 0
    for (i = 2; i <= NF; i++) total += $i
    idle = $5 + $6
  }
  NR == 1 { first_total = total; first_idle = idle }
  NR == 2 {
    busy = (total - first_total) - (idle - first_idle)
    printf "%d%%\n", 100 * busy / (total - first_total)
  }
'
