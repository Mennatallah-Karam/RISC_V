vlib work
vlog *.*v
vsim -voptargs=+accs work.tb
do wave.do
run -all