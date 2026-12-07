if status is-interactive
	# Disable welcome message
	set -g fish_greeting ""

	starship init fish | source
end
