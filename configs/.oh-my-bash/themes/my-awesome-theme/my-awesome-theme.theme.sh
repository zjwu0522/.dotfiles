SCM_THEME_PROMPT_DIRTY="🍺"
SCM_THEME_PROMPT_CLEAN=""
SCM_THEME_PROMPT_PREFIX="${_omb_prompt_green}"
SCM_THEME_PROMPT_SUFFIX="${_omb_prompt_green}"
SCM_GIT_SHOW_MINIMAL_INFO=true
OMB_PROMPT_VIRTUALENV_FORMAT=' (%s)'
OMB_PROMPT_PYTHON_VERSION_FORMAT=' (%s)'
OMB_PROMPT_CONDAENV_FORMAT=' (%s)'
OMB_PROMPT_CONDAENV_USE_BASENAME=true
OMB_PROMPT_SHOW_PYTHON_VENV=true

# Function to check Git status and display icons
get_git_status() {
    if git rev-parse --is-inside-work-tree > /dev/null 2>&1; then
        if [[ -n $(git status --porcelain) ]]; then
            echo "${_omb_prompt_reset_color}🍺 "
        else
            echo ""
        fi
    fi
}

# Initialize the custom theme for the shell prompt
function _omb_theme_vscode_initialize() {
    # Save the return code of the last command
    local RC="$?"

    # Get hostname
    local hostname="${_omb_prompt_bold_green}\u@\h${_omb_prompt_reset_color}"

    # Get Python virtual environment
    local python_venv=""
    _omb_prompt_get_python_venv

    # Set the current time (if needed, can be customized or removed)
    local current_time="\t"

    # Clear the prompt
    PS1=""

    # Add the virtual environment part if available
    PS1+=$python_venv

    # Set return status color based on success (green) or failure (brown)
    local ret_status
    if [[ ${RC} -eq 0 ]]; then
        ret_status="${_omb_prompt_bold_green}"
    else
        ret_status="${_omb_prompt_bold_brown}"
    fi

    # Append any new history entries
    history -a

    # Set the prompt structure
    PS1+=" ${hostname}:${_omb_prompt_bold_teal}\w $(get_git_status)${ret_status}→ ${_omb_prompt_normal}"
    # PS1+=" ${hostname} ${_omb_prompt_bold_teal}\W $(get_git_status)${ret_status}→ ${_omb_prompt_normal}"
}

# Add the custom prompt command to the shell prompt system
_omb_util_add_prompt_command _omb_theme_vscode_initialize
