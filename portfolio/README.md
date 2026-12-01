# Red Pitaya oscilloscope pulse-width trigger

For the v0.94 scope, `rtl/rtl/classic/red_pitaya_scope.v` produces decimated
channel values and sample-valid information in the ADC clock domain. This
standalone qualifier can consume a selected channel's threshold detector
output and matching sample enable in that domain. A board integration would
route it into the scope's trigger-source mux and match its latency to the
capture pointer path.

The module waits to observe a valid low sample after arming, counts consecutive
valid high samples and triggers at the first valid falling sample if the
count is between `lower` and `upper`, inclusive. A missed valid cycle cannot
advance the count. A separate overflow flag prevents an overlong pulse from
appearing to fit a widened window. Reset and disarm clear partial pulses.
Keep the thresholds stable during an armed capture. A zero minimum or an
inverted window disables triggering.

Run `sh portfolio/run.sh` with Icarus Verilog. The self-checking test covers
both inclusive limits, long pulses, exact counter capacity, sample gaps,
reset and disarm. Trigger selection, ring-buffer address alignment,
software register programming, Vivado timing and physical loopback remain
board-flow integration tasks.
