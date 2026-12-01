#!/bin/sh
set -eu
cd "$(dirname "$0")"
build=$(mktemp -d)
trap 'rm -f "$build/test.vvp"; rmdir "$build"' EXIT
iverilog -g2012 -s tb_pulse_width_trigger -o "$build/test.vvp" pulse_width_trigger.sv tb_pulse_width_trigger.sv
vvp "$build/test.vvp"
