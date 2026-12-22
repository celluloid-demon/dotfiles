
# Standard Bash aliases do not support positional arguments like $1, so we implement a function instead.
gpush() {

    git add . && git commit -m "$1" && git push

}
