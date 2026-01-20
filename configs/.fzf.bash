# Setup fzf
# ---------
if [[ ! "$PATH" == */home/wuzijian/.fzf/bin* ]]; then
  PATH="${PATH:+${PATH}:}/home/wuzijian/.fzf/bin"
fi

eval "$(fzf --bash)"
