#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" >/dev/null 2>&1 && pwd)"
REPO_ROOT="$(cd -- "${SCRIPT_DIR}/.." >/dev/null 2>&1 && pwd)"
SKILLS_SRC_DIR="${REPO_ROOT}/skills"

TARGET_DIR="${CURSOR_SKILLS_DIR:-${HOME}/.cursor/skills}"
REMOVE=0

usage() {
    cat <<EOF
Usage: $(basename "$0") [--target DIR] [--remove] [-h|--help]

  --target DIR   Directory to symlink skills into (default: \$CURSOR_SKILLS_DIR or ~/.cursor/skills)
  --remove       Remove every symlink managed by this script instead of installing them
EOF
}

while [[ $# -gt 0 ]]; do
    case "$1" in
        --target)
            if [[ $# -lt 2 ]]; then
                echo "error: --target requires a directory argument" >&2
                exit 1
            fi
            TARGET_DIR="$2"
            shift 2
            ;;
        --remove)
            REMOVE=1
            shift
            ;;
        -h|--help)
            usage
            exit 0
            ;;
        *)
            echo "Unknown argument: $1" >&2
            usage >&2
            exit 1
            ;;
    esac
done

if [[ ! -d "${SKILLS_SRC_DIR}" ]]; then
    echo "error: skills directory not found at ${SKILLS_SRC_DIR}" >&2
    exit 1
fi

resolved_managed_target() {
    local link_path="$1" resolved
    [[ -L "${link_path}" ]] || return 1
    resolved="$(readlink -f -- "${link_path}" 2>/dev/null || true)"
    [[ -n "${resolved}" && "${resolved}" == "${SKILLS_SRC_DIR}"/* ]] || return 1
    printf '%s\n' "${resolved}"
}

installed=0
skipped=0
removed=0

if [[ "${REMOVE}" -eq 0 ]]; then
    mkdir -p "${TARGET_DIR}"

    for skill_dir in "${SKILLS_SRC_DIR}"/*/; do
        skill_name="$(basename "${skill_dir}")"

        if [[ "${skill_name}" == "_template" ]]; then
            continue
        fi

        # cursor only cares about a SKILL.md entrypoint.
        if [[ ! -f "${skill_dir}SKILL.md" ]]; then
            echo "skip:    ${skill_name} (no SKILL.md found)"
            continue
        fi

        link_path="${TARGET_DIR}/${skill_name}"

        if resolved_managed_target "${link_path}" >/dev/null; then
            # already a symlink into this repo's skills/ dir: refresh it in case
            # the skill directory moved.
            rm -- "${link_path}"
        elif [[ -e "${link_path}" || -L "${link_path}" ]]; then
            # exists but isn't a symlink we manage (e.g. a real directory, a
            # symlink pointing somewhere unrelated, or a dangling symlink) -
            # never overwrite it.
            echo "skip:    ${link_path} already exists and is not a symlink managed by this script" >&2
            skipped=$((skipped + 1))
            continue
        fi

        ln -s -- "${skill_dir%/}" "${link_path}"
        echo "linked:  ${link_path} -> ${skill_dir%/}"
        installed=$((installed + 1))
    done
fi

# cleanup pass
shopt -s nullglob
for link_path in "${TARGET_DIR}"/*; do
    resolved="$(resolved_managed_target "${link_path}")" || continue

    if [[ "${REMOVE}" -eq 1 ]]; then
        rm -- "${link_path}"
        echo "removed: ${link_path}"
        removed=$((removed + 1))
    elif [[ ! -f "${resolved}/SKILL.md" ]]; then
        rm -- "${link_path}"
        echo "removed: ${link_path} (orphaned, source no longer valid)"
        removed=$((removed + 1))
    fi
done
shopt -u nullglob

if [[ "${REMOVE}" -eq 1 ]]; then
    echo "Removed ${removed} skill symlink(s) from ${TARGET_DIR}"
else
    echo "Installed/updated ${installed} skill symlink(s) in ${TARGET_DIR} (${skipped} skipped, ${removed} orphaned removed)"
fi
