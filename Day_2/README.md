# Day 2: Mathematics for Quantum Computing & First QASM Code

## Overview
Today's focus was bridging the gap between foundational mathematical concepts and practical quantum circuit implementation. I explored why linear algebra is essential for describing quantum systems and wrote my very first quantum circuit using OpenQASM.

---

## Concepts & Notes

### 1. Why Mathematics in Quantum Computing?
![Why Math](Why_Math.jpeg)

Unlike classical bits that exist strictly as 0 or 1, quantum bits (qubits) operate in complex vector spaces. Mathematics provides the exact language needed to describe quantum phenomena:
* *Superposition:* Represented using linear combinations of basis vectors.
* *Quantum Gates:* Modeled as unitary matrices that rotate or transform qubit states.
* *Measurement:* Calculated using probability amplitudes and inner products.

---

### 2. Quantum Math Toolkit
![Math Toolkit](Math_Tool_kit.jpeg)

The core mathematical tools required to build and analyze quantum circuits include:
* *Complex Numbers:* Used to represent probability amplitudes and phase information.
* *Vectors & Dirac (Bra-Ket) Notation:* Column vectors ($|0\rangle$, $|1\rangle$) represent qubit states in Hilbert space.
* *Matrices & Tensor Products:* Matrices represent quantum operators (like Hadamard or Pauli gates), while tensor products ($\otimes$) combine multiple qubits into a single system.
