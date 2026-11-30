set shell := ["nu", "-c"]
set script-interpreter := ["nu"]

[default]
_list:
    @just --list

# show changes symsync would make
plan:
    symsync plan

# link dotfiles into place
sync:
    symsync sync
