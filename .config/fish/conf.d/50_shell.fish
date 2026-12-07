# A process start costs ~10ms here (endpoint security agent), so a cache hit runs only builtins.
# The resolved path is in the stamp because all nix store files have mtime 1.
function __cached_init --argument-names name
    set -l bin (path resolve (command -s $name))
    or return
    set -l stamp "# $bin "(path mtime $bin)
    set -l file ~/.cache/fish/init-$name.fish
    set -l first_line
    test -f $file; and read -l first_line <$file
    if test "$first_line" != "$stamp"
        mkdir -p ~/.cache/fish
        begin
            echo $stamp
            $bin $argv[2..]
        end >$file
        or begin
            rm -f $file
            return 1
        end
    end
    source $file
end

__cached_init fzf --fish

# Use kubectl's completion on `k`
complete k -n __kubectl_clear_perform_completion_once_result

__cached_init starship init fish --print-full-init

source ~/.config.fish.local
