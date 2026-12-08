OPENQASM 3.0; //specefies the program uses openqasm 3.0 version
include "stdgates.inc"; //import the standarded gates each as x,h and s

qubit[3] q; 
bit[3] c; 

h q[0];
cx q[0],q[1];
cx q[0], q[2];

c= measure q;