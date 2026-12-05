OPENQASM 3.0;

/*
This program creates two qubits.
The qubits store quantum information.
One classical bit is created to store.
One measurement result.
*/
include "stdgates.inc";
//importing standard quantum gates
qubit[4] q;
//create four qubits to store quantum information.
bit[1] c;
//create one classical bit to store a measurement result
