# Quantum State Preparation & Bloch Sphere Rotations in OpenQASM 3.0

This repository demonstrates basic single-qubit manipulation, state preparation, and Bloch sphere rotations using **OpenQASM 3.0** on the **IBM Quantum Platform**.

---

## 1. Arbitrary Qubit Rotation (`RY` and `RZ` Gates)

![Arbitrary Qubit Rotation](Program%20on%20Bloch%20Sphere%20Rotation.png)

### Overview
In this circuit, a single qubit initialized in the ground state $|0\rangle$ undergoes continuous rotational transformations around the Y and Z axes of the Bloch sphere before being measured.

### OpenQASM 3.0 Code
```qasm
OPENQASM 3.0;
include "stdgates.inc";

qubit[1] q;
bit[1] c;

ry(pi/3) q[0]; // Tilt 60 degrees around the Y-axis
rz(pi/2) q[0]; // Rotate 90 degrees around the Z-axis (phase shift)

c = measure q;
```

### Key Takeaways
* **`ry(pi/3)`**: Tilts the state vector away from the $|0\rangle$ pole by $\frac{\pi}{3}$ radians ($60^\circ$), creating an unequal superposition of $|0\rangle$ and $|1\rangle$.
* **`rz(pi/2)`**: Applies a relative phase rotation around the vertical Z-axis without altering measurement probabilities in the computational basis.
* **Q-sphere Visualization**: Shows the resulting phase angle ($7\pi/4$) and state distribution prior to measurement collapse.

---

## 2. Basis States & Superposition Preparation (`X`, `H`, and `S` Gates)

![Basis States and Superposition](Program%20on%20Superposition.png)

### Overview
This experiment demonstrates how standard Clifford gates are combined to prepare fundamental single-qubit states on the Bloch sphere—including computational basis states ($|0\rangle, |1\rangle$), superposition states ($|+\rangle, |-\rangle$), and circular/phase states ($|i\rangle$).

### Gate Operations & Target States
* **$|0\rangle$ (Ground State):** Default initialized state (no gates applied).
* **$|1\rangle$ (Excited State):** `x q[0];` — Applies a Pauli-X (bit-flip) gate.
* **$|+\rangle$ (Positive Superposition):** `h q[0];` — Applies a Hadamard gate to create an equal superposition.
* **$|-\rangle$ (Negative Superposition):** `x q[0]; h q[0];` — Flips to $|1\rangle$ first, then applies Hadamard to introduce a $\pi$ phase shift.
* **$|i\rangle$ (Phase Superposition):** `h q[0]; s q[0];` — Creates superposition via Hadamard, then applies an $S$ gate ($\frac{\pi}{2}$ phase shift).

*(Note: In the screenshot above, all gate sequences were executed sequentially in a single circuit to observe their combined state transformation).*

---

## Tools Used
* **Platform:** IBM Quantum Composer
* **Language:** OpenQASM 3.0
