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

    # todo tmp
    echo "You chose: ${preset}!"

    # ansible-playbook \

    #     "${HOME}/Scripts/Ansible/packages.yml" \
    #     --extra-vars "preset=${preset}" \
    #     --ask-become-pass

}

main "$@"
