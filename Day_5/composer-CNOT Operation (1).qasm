OPENQASM 3.0;
include "stdgates.inc";

qubit[5] q;
bit[4] c;

h q[0];        
cx q[0], q[1];
x q[2];
cx q[2], q[3]; 
h q[4];
c=measure q;

