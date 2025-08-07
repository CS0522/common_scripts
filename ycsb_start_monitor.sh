#!/usr/bin/env bash

# Configs
monitor_output_file=$1
pid_file="/tmp/top_monitor.pid"
target_process="ycsb"

mkdir -p /tmp

# Check if is already in monitoring
if [ -f "$pid_file" ]; then
  echo "Monitor is already running"
  exit 1
fi

# Detect if target process is running, if not, do nothing
while :; do
  if pgrep -x "$target_process" >/dev/null; then
    # Start 'top' command, interval is 10 seconds
    top -b -d 10 -p $(pgrep -x "$target_process") > "$monitor_output_file" &
    # Save the pid of 'top'
    echo $! > "$pid_file"
    break
  fi
  sleep 5
done

# Keep running until 'top' killer is invoked
wait $(cat "$pid_file")
rm -f "$pid_file"