set shell := ["bash", "-euo", "pipefail", "-c"]

# list recipes
default:
    @just --list

# enable tracked git hooks (run once per clone)
setup:
    git config core.hooksPath .githooks

save-extensions:
    code --list-extensions > extensions.txt

restore-extensions:
    grep -v '^[[:space:]]*$' extensions.txt | sed 's/^/--install-extension /' | xargs code
