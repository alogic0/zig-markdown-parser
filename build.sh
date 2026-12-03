#!/bin/sh
set -eu

zig_version="0.17.1"
zig_exe="${ZIG_EXE:-${HOME}/.zig/${zig_version}/files/zig}"

if [ ! -x "${zig_exe}" ]; then
    if [ -n "${ZIG_EXE:-}" ]; then
        echo "configured Zig compiler not found: ${zig_exe}" >&2
        exit 1
    fi
    path_zig="$(command -v zig || true)"
    if [ -n "${path_zig}" ] && [ -x "${path_zig}" ]; then
        zig_exe="${path_zig}"
    else
        echo "required Zig compiler not found: ${zig_exe}" >&2
        exit 1
    fi
fi

exec "${zig_exe}" build "$@"
