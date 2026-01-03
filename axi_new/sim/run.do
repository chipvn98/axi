vlib work
vlog -cover bcesft ../tb/*.sv
vsim -coverage -c tb_top

# Chạy đủ thời gian để tất cả transaction hoàn tất
run 500ns

# Lưu coverage
coverage save -file axi.ucdb -all
coverage report -all

quit
