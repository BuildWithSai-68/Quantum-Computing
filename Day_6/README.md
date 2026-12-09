# Quantum Gates Practical — OpenQASM 3.0

A hands-on collection of **25 quantum computing experiments** written in **OpenQASM 3.0**, covering fundamental single-qubit gates, rotational gates, phase manipulation, and multi-qubit entanglement.

---

## 📋 Overview

This repository contains practical exercises designed to build intuition around how quantum states evolve, interfere, and entangle when different quantum gates are applied. Each experiment includes OpenQASM 3.0 code ready to run on simulators like **IBM Quantum Composer** or **Qiskit**.

---

## 🧠 Topics Covered

### 1. Single-Qubit Pauli & Hadamard Gates (Exercises 1–8)
* **Bit-Flip (`X` Gate):** Flipping a qubit from `|0⟩` to `|1⟩` with deterministic measurement outcomes.
* **Phase-Flip (`Z` Gate):** Observing how phase changes affect `|0⟩` and `|1⟩` without altering computational basis probabilities.
* **Pauli-Y (`Y` Gate):** Comparing combined bit and phase flips against the `X` gate.
* **Superposition (`H` Gate):** Building a fair quantum coin (`50% |0⟩`, `50% |1⟩`) and verifying reversibility (`H · H = I`).
* **Phase Kickback / Interference (`H - Z - H`):** Demonstrating how sandwiching a `Z` gate between two Hadamard gates converts phase differences into measurable bit flips.

### 2. Phase & Rotational Gates (Exercises 9–15)
* **`S` and `T` Gates:** Exploring `π/2` and `π/4` phase shifts between Hadamard gates and analyzing non-50/50 interference probabilities.
* **Custom Probability Amplitudes:** Tuning rotation angles (`ry(pi/3)`) to achieve biased outcomes (`75% |0⟩`, `25% |1⟩`).
* **Bloch Sphere Rotations (`RX`, `RY`, `RZ`):**
  * Creating equal superposition with `ry(pi/2)`.
  * Flipping states using `ry(pi)`.
  * Introducing relative imaginary phases with `rx(pi/2)`.
  * Rotating around the Z-axis with `rz(pi/2)` while preserving measurement probabilities.

### 3. Multi-Qubit Gates & Entanglement (Exercises 16–25)
* **Independent Superposition:** Creating two and three independent quantum coins using parallel `H` gates.
* **Controlled Gates (`CX` / `CZ`):**
  * Conditional target flipping using `CNOT` (`cx`) based on control qubit state.
  * Applying `CZ` to `|11⟩` and understanding why global/local phases are invisible in standard probability measurements.
* **Qubit Swapping (`SWAP`):** Transferring quantum states across registers.
* **Bell States & Un-entanglement:**
  * Generating maximally entangled Bell states: `(|00⟩ + |11⟩) / √2` and `(|00⟩ - |11⟩) / √2`.
  * Reversing entanglement back to the initial `|00⟩` state.
* **GHZ State:** Entangling 3 qubits so all measure as `000` or `111` simultaneously.

---

## 🚀 How to Run

1. Open [IBM Quantum Composer](https://ibm.com) or a local Python environment with **Qiskit** installed.
2. Copy any OpenQASM 3.0 snippet from the practical files.
3. Ensure `c = measure q;` is uncommented when running hardware or shot-based simulations to inspect measurement histograms.
4. View the **Statevector**, **Probabilities**, and **Q-Sphere** visualizations to verify expected theoretical results.

---

## 🛠️ Tech Stack
* **Language:** OpenQASM 3.0
* **Standard Library:** `stdgates.inc`
* **Recommended Simulators:** IBM Quantum Composer / Qiskit Aer






Practical on quantum gates
## Single qubit gates

1.Create 1 qubit and apply on gate. Predict what you will measure
OPENQASM 3.0;
include "stdgates.inc";
qubit[1] q;
bit[4] c;
x q[0];
c=measure q;

2.Turn a qubit that starts at 0 into a certain 1
OPENQASM 3.0;
include "stdgates.inc";
qubit[1] q;
bit[4] c;
x q[0];
c=measure q;

## steps involved
1... Declare 1 qubit q and classical bit 1 c.
2... x on q[0]; flips 0 to 1.
3... Measure all qubits: c=measure q.
4... Read Probabilities, state vector and Q-sphere.

3.Apply Z gate to |0>. Does the measurement change.
OPENQASM 3.0;
include "stdgates.inc";
qubit[1] q;
bit[1] c;
z q[0];
c=measure q;

4.Prepare |1> and then apply z.What happens to the probabilities
OPENQASM 3.0;
include "stdgates.inc";
qubit[1] q;
bit[1] c;
x q[0];
z q[0];
c=measure q;

5.Build a fair quantum coin:50% 0 and 50% 1
OPENQASM 3.0;
include "stdgates.inc";
qubit[1] q;
bit[1] c;
h q[0];

6.Apply y to |0>.How is different form x..?
OPENQASM 3.0;
include "stdgates.inc";
qubit[1] q;
bit[1] c;
y q[0];

7.Apply h twice .Predict the result and explain why?
OPENQASM 3.0;
include "stdgates.inc";
qubit[1] q;
bit[1] c;
h q[0];
h q[0];
c=measure q;

8.Show that z can change the result when it sits between 2 h gates?
OPENQASM 3.0;
include "stdgates.inc";
qubit[1] q;
bit[1] c;
h q[0];
z q[0];
h q[0];
c=measure q;

9.Put S between 2 h gates .What probabilities do you expect?
OPENQASM 3.0;
include "stdgates.inc";
qubit[1] q;
bit[1] c;
h q[0];
s q[0];
h q[0];
c=measure q;

10.Put T between 2 h gates.Why are their probabilities not 50/50?
OPENQASM 3.0;
include "stdgates.inc";
qubit[1] q;
bit[1] c;
h q[0];
t q[0];
h q[0];
//c=measure q;

11.Make a qubit that gives 0 with 75% and 1 with 25%?
OPENQASM 3.0;
include "stdgates.inc";
qubit[1] q;
bit[1] c;
h q[0];
t q[0];
h q[0];
t q[0];
h q[0];
//c=measure q;

OPENQASM 3.0;
include "stdgates.inc";
qubit[1] q;
bit[1] c;
//ry(teta) tilts the qubit by any angle
ry(pi/3) q[0];
//c=measure q;

12.create an equal blend using rotational gates?
OPENQASM 3.0;
include "stdgates.inc";
qubit[1] q;
bit[1] c;
ry(pi/2) q[0];
//c=measure q;

13.Flip a qubit using the rotational gate?
OPENQASM 3.0;
include "stdgates.inc";
qubit[1] q;
bit[1] c;
ry(pi) q[0];
//c=measure q;

14.Apply rx(pi/2) to |0> what do you measure and what changes in the state?
OPENQASM 3.0;
include "stdgates.inc";
qubit[1] q;
bit[1] c;
rx(pi/2) q[0];
//c=measure q;

15.Apply rz to |0>,Show that the probabilities do not change?
OPENQASM 3.0;
include "stdgates.inc";
qubit[1] q;
bit[1] c;
//rz turns around the vertical axis
rz(pi/2) q[0];
//c=measure q;

16.Make two independent fair coins?
OPENQASM 3.0;
include "stdgates.inc";
qubit[2] q;
bit[1] c;
h q[0];
h q[1];
//c=measure q;

17.Set the control to 1 and apply cnot the tell me what is the target?
OPENQASM 3.0;
include "stdgates.inc";
qubit[2] q;
bit[1] c;
x q[0];
//c=measure q;
cx q[0], q[1];
//cnot flips the target when the control is 1
//control is q0 and target is q1

18.Apply cnot with the control left at 0.what is the target?
OPENQASM 3.0;
include "stdgates.inc";
qubit[2] q;
bit[1] c;
//c=measure q;
cx q[0], q[1];

19.Move the one from qubit 0 to qubit 1?
OPENQASM 3.0;
include "stdgates.inc";
qubit[2] q;
bit[1] c;
//c=measure q;
x q[0];
swap q[0], q[1];

20.Apply CZ to |1>. I the phase visible in the probabilities?
OPENQASM 3.0;
include "stdgates.inc";
qubit[2] q;
bit[1] c;
//c=measure q;
x q[0];
x q[1];
cz q[0],q[1];

21.Create a bell state (|00> + ||11>)/sqrt2.
OPENQASM 3.0;
include "stdgates.inc";
qubit[2] q;
bit[1] c;
//c=measure q;
h q[0];
cx q[0],q[1];


22.Create a bell state (|00> - ||11>)/sqrt2.
OPENQASM 3.0;
include "stdgates.inc";
qubit[2] q;
bit[1] c;
//c=measure q;
x q[0];
h q[0];
cx q[0],q[1];

23.Create a bell pair and un-entangle it back to |00>
OPENQASM 3.0;
include "stdgates.inc";
qubit[2] q;
bit[1] c;
//c=measure q;
h q[0];
cx q[0], q[1];
cx q[0], q[1];
h q[0];

24.Entangle 3 qubits so they are all 0 or all 1?
OPENQASM 3.0;
include "stdgates.inc";
qubit[3] q;
bit[1] c;
//c=measure q;
h q[0];
cx q[0], q[1];
cx q[0],q[2];

25.Uniform superpostion of 3 qubits?
OPENQASM 3.0;
include "stdgates.inc";
qubit[3] q;
bit[1] c;
//c=measure q;
h q[0];
h q[1];
h q[2];





