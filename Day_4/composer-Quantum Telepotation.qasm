OPENQASM 3.0; //specefies the program uses openqasm 3.0 version
include "stdgates.inc"; //import the standarded gates each as x,h and s

qubit[3] q; 
bit[1] c; 

ry(1.0) q[0];   //secret state
h q[1]; cx q[1],q[2]; //Bell Pair
cx q[0],q[1]; h q[0]; //Alice
cx q[1],q[2]; cz q[0], q[2];  //Bob
ry(-1.0) q[2];  //check step

c[0]=measure q[2];