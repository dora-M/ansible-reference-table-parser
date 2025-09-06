#!/bin/bash

# === HEADER ===
# Print script header with hostname and current user
echo ""
echo "                SHELL --- tables.sh (localhost: $(hostname); user: $(whoami))"
echo ""

# === TABLE 1: USERS ===
# Print a table with information about logged-in users
printf "%-12s %-8s %-8s %-6s %-14s |%-15s | %-s\n" "USERGROUP" "Status" "TTY" "used" "datetime" "serialnmbgroup" "desctiption"

# For each logged-in user:
# - Get their primary group
# - Mark status as "on"
# - Show their TTY and a fixed datetime
# - Generate a serial number (G001, G002, …)
# - Add description "session"
who | awk -v dt="05.09 16:10" '{
  cmd="id -gn " $1; cmd | getline grp; close(cmd);
  i++;
  printf "%-12s %-8s %-8s %-6s %-14s |%-15s | %-s\n", grp, "on", $2, "-", dt, sprintf("G%03d", i), "session"
}'

echo ""
# === TABLE 2: PROCESSES ===
# Print a table with information about processes
printf "%-10s %-6s %-12s %-7s %-15s %-14s |%-15s | %-s\n" "USER" "Status" "USERGROUP" "used" "column" "datetime" "serialnmbgroup" "desctiption"

# For the first 10 processes (sorted by PID):
# - Extract user, status, command name, and CPU usage
# - Get the user's primary group
# - Mark "used" as "x" if CPU usage > 0, otherwise "-"
# - Show a fixed datetime
# - Generate a serial number (G001, G002, …)
# - Add description "proc"
ps -eo user=,stat=,comm=,%cpu= --no-headers --sort=pid | head -10 | awk -v dt="05.09 16:10" '{
  user=$1; status=$2; col=$3; cpu=$4;
  cmd="id -gn " user; cmd | getline grp; close(cmd);
  i++;
  used = (cpu > 0 ? "x" : "-");
  printf "%-10s %-6s %-12s %-7s %-15s %-14s |%-15s | %-s\n", user, status, grp, used, col, dt, sprintf("G%03d", i), "proc"
}'

# === FOOTER ===
# Print footer
echo "END"
