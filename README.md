# Server Health Checker

A Bash script that reports disk space, memory and uptime,
and warns when the disk is 80% full or more.
It runs every hour using cron and saves results to a log.

## Run it
bash health.sh

## What broke and how I fixed it
Cron rejected my schedule with "bad day-of-week".
A schedule needs five time fields before the command.
I corrected the line and checked it with crontab -l.
