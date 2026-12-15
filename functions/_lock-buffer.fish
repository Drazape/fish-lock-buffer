function _lock-buffer --description='Write buffer from bindings' --on-event=fish_postexec
    if string match --quiet -- ^(commandline --current-buffer | string escape --style=regex) {$_locked_buffer}
        commandline --current-buffer -- {$_locked_buffer}
    else
        set --erase --global -- _locked_buffer
    end
end
