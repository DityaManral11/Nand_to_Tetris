
load RAM8K.hdl,
output-file RAM8K.out,
compare-to RAM8K.cmp,
output-list address%D1.3.13 in%D1.6.16 load%B2.1.2 out%D1.6.16;

set address %B0000000000000,
set in 12345,
set load 1,
tick,
tock,
output;

set address %B1000000000000,
set in 23456,
set load 1,
tick,
tock,
output;

set address %B1111111111111,
set in 30000,
set load 1,
tick,
tock,
output;

set load 0,
set address %B0000000000000,
eval,
output;

set address %B1000000000000,
eval,
output;

set address %B1111111111111,
eval,
output;
