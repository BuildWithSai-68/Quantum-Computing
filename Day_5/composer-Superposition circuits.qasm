OPENQASM 3.0;
include "stdgates.inc";

qubit[3] q;
bit[3] c;


h q[0];
h q[1];
h q[2];

c=measure q;

