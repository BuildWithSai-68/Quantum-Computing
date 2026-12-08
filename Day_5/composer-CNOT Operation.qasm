OPENQASM 3.0;
include "stdgates.inc";

qubit[2] q;
bit[2] c;

x q[0];        //control=1
cx q[0], q[1]; //flips the target

c=measure q;

