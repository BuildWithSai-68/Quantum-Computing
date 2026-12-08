OPENQASM 3.0; //specefies the program uses openqasm 3.0 version
include "stdgates.inc"; //import the standarded gates each as x,h and s

qubit[1] q; //create a quantum register containing one qubit
bit[1] c; //create a classical register containing one bit

ry(pi/3) q[0];  //tilt 60 degrees
rz(pi/2) q[0];  //spin around vertical

c= measure q;