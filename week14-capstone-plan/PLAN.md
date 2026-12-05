# Capstone Plan: Back up with a Heartbeat

## Problem
The Driftwood Books owner copies daily sales files by hand, which takes about 20 minutes every week and is easy to skip during busy shifts. When her market tablet died, she nearly lost an entire week of sales records. A small script can archive her sales folder automatically and keep recent copies safe.

## What it does
heartbeat-backup.sh takes a source directory and a backup folder, creates a timestamped .tar.gz archive, keeps the 3 newest copies, and deletes older ones. Sample output:

heartbeat-backup: Created backup-20261207-090000.tar.gz
heartbeat-backup: Removed 1 old archive. Done.
Options: --help prints usage, and --keep N sets how many backups to keep. Exit codes: 0 for success, 1 for missing source directory, 2 for empty source directory, and 3 if tar fails.

## How it works
Four functions: usage(), log(), create_backup(), and prune_old(). create_backup() runs tar -czf with a date timestamp, and prune_old() uses ls -t with tail -n +4 in a loop to remove older files. My spike proved tar and ls -t work cleanly when filenames include seconds so sorting never ties. I expect about 75 lines total.

## What can go wrong
Missing source folder: print an error and exit 1. Empty source folder: warn the user and exit 2 without creating an empty archive. tar failure or unwritable backup folder: log the error and exit 3. Every run appends a timestamped line to backup.log, such as: 2026-12-07 09:00:00 heartbeat-backup: OK backup-20261207-090000.tar.gz
.
## How I will test it
Run 1: run the script 4 times on a fake testdata folder with 2 CSV files and verify 3 archives stay and 1 is deleted (exit 0). Run 2: pass a missing folder path and verify exit 1. Run 3: pass an empty folder and verify exit 2. Run 4: test --help and verify usage text prints with exit 0.

## Week 15 schedule
Mon and Tue (3 hours): write usage(), log(), and create_backup() on fake data. Wed (2 hours): add prune_old(), input checks, and backup.log. Thu (1.5 hours): write README.md with sample output and add code comments. Fri (1.5 hours): make final commits, record the 60 to 90 second screencast, and submit. Cut line: if I run behind, drop --keep N and keep a fixed default of 3 backups.
