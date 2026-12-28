#!/usr/bin/env fish

if test "$(hostname)" = "worldmachine"
	switch $argv[1]
		case 0
			borg --progress --iec create --list --stats --exclude-from=/home/niko/Documents/backup_exclusions.txt external@tower:backups/Backups::worldmachine-(date --iso-8601=seconds) /home/niko
			or exit 1
		case 1
			borg --progress --iec prune external@tower:backups/Backups --list --keep-within=14d --keep-weekly=4 --keep-monthly=6 --keep-yearly=2
			or exit 1
		case 2
			borg --progress --iec compact external@tower:backups/Backups
			or exit 1
		case 3
			borg --progress --iec check --verify-data external@tower:backups/Backups
			or exit 1
		case 4
			borg --progress --iec create --list --stats --exclude=/home/external root@tower:/home/external/server::tower-(date --iso-8601=seconds) /home
			or exit 1
		case 5
			borg --progress --iec prune external@tower:server --list --keep-within=14d --keep-weekly=4 --keep-monthly=6 --keep-yearly=2
			or exit 1
		case 6
			borg --progress --iec compact external@tower:server
			or exit 1
		case 7
			borg --progress --iec check --verify-data external@tower:server
			or exit 1
	end
else
	echo "noop"
end
