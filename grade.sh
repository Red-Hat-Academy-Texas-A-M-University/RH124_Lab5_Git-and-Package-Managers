#!/bin/bash
set -e

BASE=/opt/files
GREEN="\033[0;32m"
RED="\033[0;31m"
RESET="\033[0m"

pass() { echo -e "${GREEN}[PASSED]${RESET} $1"; }
fail() { echo -e "${RED}[FAILED]${RESET} $1"; }

if [[ -n $(sudo dnf list installed | grep fortune-mod) ]]; then
	pass "Fortune-mod is installed"
else
	fail "Fortune-mod is not installed"
fi

if [[ "$(sudo dnf info cowsay 2>/dev/null | grep Version | awk '{print $3}')" == "3.7.0" ]]; then
	pass "Cowsay is up to date"
else
	fail "Cowsay is not up to date"
fi
