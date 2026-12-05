#!/bin/bash
# spike.sh - can tar make timestamped backups and ls list the oldest ones?

for i in 1 2 3 4 5; do
	tar -czf "testdata/backup-$i-$(date +%Y%m%d-%H%M%S).tar.gz" testdata/sales.csv
	sleep 1
done

ls -t testdata/backup-*.tar.gz | tail -n +4
