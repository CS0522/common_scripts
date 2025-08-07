#!/usr/bin/env bash

pid_file="/tmp/top_monitor.pid"

if [ -f "$pid_file" ]; then
  kill -9 $(cat "$pid_file")
  rm -f "$pid_file"
  echo "Monitor has been shut down"
else
  echo "No monitor is running"
fi