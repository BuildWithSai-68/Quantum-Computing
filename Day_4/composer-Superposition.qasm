OPENQASM 3.0; //specefies the program uses openqasm 3.0 version
include "stdgates.inc"; //import the standarded gates each as x,h and s

qubit[1] q; //create a quantum register containing one qubit
bit[1] c; //create a classical register containing one bit

// Keep ONE option, delete the others
//x q[0];                //|1> 
//applies x gate and changes 0 to 1
h q[0];              //|+> //apply hadamard gate and create a superposition(+)
x q[0]; h q[0];      //|-> //applies x gate and followed by h gate creates negative state
h q[0]; s q[0];      //|i>  //applies h gate and followed by s gate creates identity
// (no gate at all = |0>)
c= measure q;