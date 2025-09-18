#!/bin/bash
<<note

this script  takes backup of any destination path given in argument. and also it save only recent 3 backups. 
note
#!/bin/bash

echo "Enter Source directory path:"
read source_dir

function create_backup {
    timestamp=$(date '+%y-%m-%d_%H-%M-%S')
    backup_dir="${source_dir}/backup_${timestamp}"
    zip -r "${backup_dir}.zip" "$source_dir" >/dev/null
    if [ $? -eq 0 ]; then
        echo "Backup created: ${backup_dir}.zip"
    else
        echo "Error creating backup!"
    fi
}

function perform_rotation {
    backups=($(ls -t "${source_dir}/backup_"*.zip 2>/dev/null))
    if [ "${#backups[@]}" -gt 3 ]; then
        backups_remove=("${backups[@]:3}")
        for backup in "${backups_remove[@]}"; do
            rm -f "$backup"
            echo "Old backup removed: $backup"
        done
    fi
}

create_backup
perform_rotation

