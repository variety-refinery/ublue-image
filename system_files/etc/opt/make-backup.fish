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
	end
else
	switch $argv[1]
		case 0
			sudo borg --progress --iec create --list --stats --exclude=/var/home/external /var/home/external/server::tower-(date --iso-8601=seconds) /var/home
			or exit 1
		case 1
			borg --progress --iec prune /var/home/external/server --list --keep-within=14d --keep-weekly=4 --keep-monthly=6 --keep-yearly=2
			or exit 1
		case 2
			borg --progress --iec compact /var/home/external/server
			or exit 1
		case 3
			borg --progress --iec check --verify-data /var/home/external/server
			or exit 1
	end
end
