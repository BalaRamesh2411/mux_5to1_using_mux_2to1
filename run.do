vlib work
vlog mux_5to1_tb.v
vsim -voptargs="+acc" work.tb
add wave -r *
run -all
