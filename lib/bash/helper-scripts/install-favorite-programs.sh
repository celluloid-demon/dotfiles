#!/bin/bash

# Exit on error
set -e

main() {

    if ! command -v ansible-playbook &>/dev/null; then

        echo "Error: Ansible is not installed."
        exit 1

    fi

    PS3="Select preset: "

    select preset in lenovo-legion lenovo-legion-win11; do

        if [[ -n "$preset" ]]; then

            break

        fi

        echo "Invalid selection. Try again."

    done

    ansible-playbook \
        "${DOTFILE_PLAYBOOKS}/${preset}.yml" \
        --inventory localhost, \
        --ask-become-pass

        # Note: The trailing comma in localhost, is intentional. It tells Ansible to interpret this as an inline host list rather than a filename. @ai

}

main "$@"
