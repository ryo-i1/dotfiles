#!/usr/bin/env bash
set -euo pipefail

# wezterm/install.sh

##################################################
# Root Paths
##################################################

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo_root="$(cd "${script_dir}/../.." && pwd)"  # use for script path
wezterm_root="${repo_root}/common/wezterm"      # use for link path

# load library
source "${repo_root}/lib/common.sh"
source "${repo_root}/lib/args.sh"


##################################################
# Args
##################################################

args_init
args_register_value "--home"
args_parse "$@"

arg_home="$(args_get "--home" || true)"
logical_home="${arg_home:-$HOME}"


##################################################
# Paths rewrite
##################################################

rewrite_home_prefix() {
    local path=$1
    if [[ "${path}" == "${HOME}"* ]]; then
        printf '%s\n' "${logical_home}${path#$HOME}"
    else
        printf '%s\n' "${path}"
    fi
}


##################################################
# Paths
##################################################

# root
logical_wezterm_root="$(rewrite_home_prefix "${wezterm_root}")"

# source (dotfiles)
src_dotwezterm="${logical_wezterm_root}/dotwezterm"

# destination
dst_config_dir="${logical_home}/.config"
dst_wezterm_dir="${dst_config_dir}/wezterm"

# backup
backup_suffix="$(date +%Y%m%d_%H%M%S)"
backup_root="${logical_home}/.dotfiles_backup/wezterm"


##################################################
# Install
##################################################

install_wezterm_config() {
    if [[ ! -d "${src_dotwezterm}" ]]; then
        warn "skip: ${src_dotwezterm} does not exist"
        return
    fi

    mkdir -p "${dst_config_dir}"

    link_if_needed \
        "${src_dotwezterm}" \
        "${dst_wezterm_dir}" \
        "${backup_root}" \
        "${backup_suffix}"
}


##################################################
# Main
##################################################

main() {
    log "Start WezTerm setup"

    install_wezterm_config

    log "Done"
}

main
