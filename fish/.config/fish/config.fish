# Host-specific settings: optional, untracked conf.d/site.fish (autoloaded; see AGENTS.md).

if status is-interactive
    fish_vi_key_bindings
    command -q atuin; and atuin init fish | source
    # some hosts ship the prompt as `starship-rs`
    if command -q starship
        starship init fish | source
    else if command -q starship-rs
        starship-rs init fish | source
    end

    function fzf-complete-from-tmux
        tmux capture-pane -pS -100 | \
            tail -r | \
            rg -o "[\w\d_\-\./]+" | \
            awk 'length($0) >= 5 && !seen[$0]++ { print }' | \
            fzf --height=40% --no-sort --exact +i
    end

    function fzf_complete_tmux
        set -l result (fzf-complete-from-tmux 2>/dev/null)
        if test $status -eq 0
            commandline -i "$result"
            commandline -f repaint
        end
    end

    bind \cT fzf_complete_tmux
    bind \cT -M insert fzf_complete_tmux
end

# Added by LM Studio CLI (lms)
set -gx PATH $PATH /Users/maxim/.cache/lm-studio/bin
# End of LM Studio CLI section

