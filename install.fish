#!/usr/bin/env fish
if test (count {$argv}) -ge 1
    set --function -- root_dir {$argv[1]}/
else
    set --function -- remote usr/local/
end

# get from the remote GitHub repository
if set --query --local -- remote
    if ! fish_is_root_user
        echo -- (status basename): 'Must be ran as root'
        return 1
    end
    # Setup Cleanup
    function cleanup_temporary_repository --description='Nuke temporary repository on exit' --on-event=fish_exit
        rm -rf -- {$repository_dir}
    end

    begin
        set --local -- proj_name fish-lock-buffer
        set --local -- repository_dir /tmp/{$proj_name}-(random)
        git clone --filter=blob:none https://github.com/Drazape/{$proj_name}.git "$repository_dir" ||
            return 2
        cd {$repository_dir}
    end
end

# Populate
install -D --mode=644 -- "$root_dir"functions/* "$remote"share/fish/vendor_functions.d/
install -D --mode=644 -- "$root_dir"conf.d/bind-lock-buffer.fish "$out"/"$remote"share/fish/vendor_conf.d/bind-lock-buffer.fish
