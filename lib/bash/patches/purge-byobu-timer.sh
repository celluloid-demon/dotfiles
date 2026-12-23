
# Override $PS1 and purge of byobu timer and status (must be loaded AFTER byobu config is sourced)
if [[ "$PS1" == '$(byobu_prompt_runtime) --> $(byobu_prompt_status)\n'* ]]; then

	PS1="${PS1#'$(byobu_prompt_runtime) --> $(byobu_prompt_status)\n'}"

fi
