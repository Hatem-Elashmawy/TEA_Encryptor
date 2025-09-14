onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -radix hexadecimal /tea_encryptor_tb/clk
add wave -noupdate -radix hexadecimal /tea_encryptor_tb/reset_n
add wave -noupdate -radix hexadecimal /tea_encryptor_tb/key_part
add wave -noupdate -radix hexadecimal /tea_encryptor_tb/data_part
add wave -noupdate -radix hexadecimal /tea_encryptor_tb/key_valid
add wave -noupdate -radix hexadecimal /tea_encryptor_tb/data_valid
add wave -noupdate -radix hexadecimal /tea_encryptor_tb/cipher_part
add wave -noupdate -radix hexadecimal /tea_encryptor_tb/cipher_ready
add wave -noupdate -radix hexadecimal /tea_encryptor_tb/tv_v0
add wave -noupdate -radix hexadecimal /tea_encryptor_tb/tv_v1
add wave -noupdate -radix hexadecimal /tea_encryptor_tb/tv_k0
add wave -noupdate -radix hexadecimal /tea_encryptor_tb/tv_k1
add wave -noupdate -radix hexadecimal /tea_encryptor_tb/tv_k2
add wave -noupdate -radix hexadecimal /tea_encryptor_tb/tv_k3
add wave -noupdate -radix hexadecimal /tea_encryptor_tb/tv_expected_v0
add wave -noupdate -radix hexadecimal /tea_encryptor_tb/tv_expected_v1
add wave -noupdate -radix hexadecimal /tea_encryptor_tb/test_count
add wave -noupdate -radix hexadecimal /tea_encryptor_tb/error_count
add wave -noupdate -radix hexadecimal /tea_encryptor_tb/file
add wave -noupdate -radix hexadecimal /tea_encryptor_tb/scan_result
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ps} 0}
quietly wave cursor active 0
configure wave -namecolwidth 228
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
WaveRestoreZoom {0 ps} {881 ps}
