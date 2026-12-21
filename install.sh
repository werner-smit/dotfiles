# Function to create symlinks for files and folders
create_symlinks() {
    local source_dir=$1
    local destination_dir=$2
    local excludes="$(basename "$0") .git ${3:-}"

    cd "$source_dir"

    for f in *;
    do
        is_in_exclude=0
        for exclude in $excludes;
        do
            if [ "$f" = "$exclude" ]
            then
                is_in_exclude=1
            fi
        done

        abspath=$(pwd)/$f
        absinstallpath=$destination_dir/$f

        if [ ! $is_in_exclude -eq 1 ];
        then
            if [[ -L $absinstallpath || ! -f $absinstallpath ]]
            then
                echo "[Re]creating symlink: ln -is $abspath $absinstallpath"
                ln -sf "$abspath" "$destination_dir"
            else
                echo "WARNING: Destination already exists. Backup create for '$abspath'"
                ln -sf "$abspath" "$destination_dir"
            fi
        fi
    done
}

EXCLUDES=".git . .. applications"

DFPATH=$(dirname $(readlink -f "$0"))
INSTALLPATH="$(realpath ~/)"
CONFIG_INSTALL_PATH="$(realpath ~/.config/)"

# Symlink files in the root directory
create_symlinks "$DFPATH" "$INSTALLPATH" "$EXCLUDES"

# Symlink files and folders in 'dotconfig'
DOTCONFIG_PATH="$DFPATH/dotconfig"
if [ -d "$DOTCONFIG_PATH" ]; then
    create_symlinks "$DOTCONFIG_PATH" "$CONFIG_INSTALL_PATH" ""
fi

# Symlink desktop entries individually (the target dir also holds app-generated entries)
APPLICATIONS_PATH="$DFPATH/applications"
if [ -d "$APPLICATIONS_PATH" ]; then
    mkdir -p ~/.local/share/applications
    create_symlinks "$APPLICATIONS_PATH" "$(realpath ~/.local/share/applications)" ""
fi

echo "Installation done."
