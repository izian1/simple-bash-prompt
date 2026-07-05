# simple-bash-prompt

A two-line Bash prompt that shows the current time and working directory. The first line carries the clock and directory; the second line is the command line, with an optional exit status marker.

Source the snippet from your shell startup file, or run the installer:

    ./install.sh

Then open a new shell. Settings live in `prompt.yml`; the installer copies it to `~/.config/simple-bash-prompt/prompt.yml`.

Run the checks with:

    bash tests/check_prompt.sh
