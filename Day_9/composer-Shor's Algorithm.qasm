OPENQASM 3.0;
include "stdgates.inc";

qubit[1] count;
qubit[4] q;
bit[4] c;

x q[0];
barrier count[0];
barrier q[0];
barrier q[1];
barrier q[2];
barrier q[3];
h count[0];
barrier count[0];
barrier q[0];
barrier q[1];
barrier q[2];
barrier q[3];
h count[0];
h count[0];
measure count[0] -> c[0];
barrier count[0];
barrier q[0];
barrier q[1];
barrier q[2];
barrier q[3];
reset count[0];
h count[0];
h count[0];
measure count[0] -> c[1];
barrier count[0];
barrier q[0];
barrier q[1];
barrier q[2];
barrier q[3];
reset count[0];
h count[0];
ctrl @ swap count[0], q[2], q[3];
ctrl @ swap count[0], q[1], q[2];
ctrl @ swap count[0], q[0], q[1];
ctrl @ swap count[0], q[2], q[3];
ctrl @ swap count[0], q[1], q[2];
ctrl @ swap count[0], q[0], q[1];
h count[0];
measure count[0] -> c[2];
barrier count[0];
barrier q[0];
barrier q[1];
barrier q[2];
barrier q[3];
reset count[0];
h count[0];
ctrl @ swap count[0], q[2], q[3];
ctrl @ swap count[0], q[1], q[2];
ctrl @ swap count[0], q[0], q[1];
if (c[2] == true) {
  p(-pi / 2) count[0];
}
h count[0];
measure count[0] -> c[3];
barrier count[0];
barrier q[0];
barrier q[1];
barrier q[2];
barrier q[3];

// @columns [0,1,1,1,1,1,2,3,3,3,3,3,4,5,6,7,7,7,7,7,8,9,10,11,12,12,12,12,12,13,14,15,16,17,18,19,20,21,22,23,23,23,23,23,24,25,26,27,28,29,30,31,32,32,32,32,32]
