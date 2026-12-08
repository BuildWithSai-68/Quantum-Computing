OPENQASM 3.0; //specefies the program uses openqasm 3.0 version
include "stdgates.inc"; //import the standarded gates each as x,h and s

qubit[2] q; 
bit[2] c; 

h q[0];
cx q[0], q[1];

c= measure q;
