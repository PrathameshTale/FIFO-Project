onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /fifo_tb/uut/clk
add wave -noupdate /fifo_tb/uut/reset
add wave -noupdate /fifo_tb/uut/wr_en
add wave -noupdate /fifo_tb/uut/rd_en
add wave -noupdate /fifo_tb/uut/data_in
add wave -noupdate /fifo_tb/uut/data_out
add wave -noupdate /fifo_tb/uut/full
add wave -noupdate /fifo_tb/uut/empty
add wave -noupdate /fifo_tb/uut/wr_ptr
add wave -noupdate /fifo_tb/uut/rd_ptr
add wave -noupdate /fifo_tb/uut/count
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {336753 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {393610 ps} {516126 ps}
