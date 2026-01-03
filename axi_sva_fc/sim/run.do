vlib work
vlog -cover bcesft ../tb/*.sv
vsim -coverage tb_top

run 200ns  ;# đủ cho tất cả transaction kết thúc

coverage save -file axi.ucdb -all

quit
