# 📅 Day 8: Grover's Search Algorithm (2-Qubit Implementation)

This directory contains the practical implementation of **Grover's Search Algorithm** built and simulated on the **IBM Quantum Platform** using **OpenQASM 3.0**.

---

## 📁 Folder Contents

| File Name | Description |
| :--- | :--- |
| [`Grover's Search Algorithm Diagram.png`](./Grover's%20Search%20Algorithm%20Diagram.png) | Screenshot of the IBM Quantum Composer circuit, Probabilities histogram, Q-Sphere, and OpenQASM 3.0 code. |
| [`composer-Grover's Search Algorithm.qasm`](./composer-Grover's%20Search%20Algorithm.qasm) | Exported OpenQASM 3.0 source code for the 2-qubit Grover search circuit targeting `|11⟩`. |

---

## 🔍 Overview & Theoretical Background

**Grover's Algorithm** is a quantum search algorithm developed by Lov Grover in 1996 for searching an unstructured database of $N$ items.

- **Classical vs. Quantum Complexity:**  
  - A classical computer requires $O(N)$ queries in the worst case (and $N/2$ on average) to find a marked item.  
  - Grover's algorithm finds the target item in **$O(\sqrt{N})$** iterations, providing a **quadratic speedup**.
- **2-Qubit Search Space ($N = 4$):**  
  - With 2 qubits, there are $2^2 = 4$ possible states (`|00⟩`, `|01⟩`, `|10⟩`, `|11⟩`).  
  - The optimal number of Grover iterations is $\approx \frac{\pi}{4}\sqrt{N} = \frac{\pi}{4}\sqrt{4} \approx 1.57$, meaning **1 single iteration** amplifies the target state's probability to **100%**.

---

## 🖼️ Circuit & Simulation Visualization

![Grover's Search Algorithm Diagram](./Grover's%20Search%20Algorithm%20Diagram.png)

---

## 🧠 Step-by-Step Circuit Breakdown

1. **Initialization / Uniform Superposition**  
   - **Gates:** Hadamard (`H`) applied to both `q[0]` and `q[1]`.  
   - **Mathematical State:**  
     $$|\psi_1\rangle = \frac{1}{2}\big(|00\rangle + |01\rangle + |10\rangle + |11\rangle\big)$$
   - Every basis state starts with an equal amplitude of $+\frac{1}{2}$ and a measurement probability of **25%**.

2. **Phase Oracle ($U_\omega$) — Marking Target State `|11⟩`**  
   - **Gates:** Controlled-Z (`CZ q[0], q[1]`).  
   - **Action:** Flips the phase of the target state `|11⟩` from $+1$ to $-1$ while leaving all other states untouched:  
     $$|\psi_2\rangle = \frac{1}{2}\big(|00\rangle + |01\rangle + |10\rangle - |11\rangle\big)$$
   - The mean amplitude across all four states drops from $0.50$ to **$0.25$**.

3. **Diffusion Operator / Amplitude Amplification ($U_s$)**  
   - **Gates:** `H` $\rightarrow$ `X` $\rightarrow$ `CZ` $\rightarrow$ `X` $\rightarrow$ `H` on `q[0]` and `q[1]`.  
   - **Action:** Performs an **inversion about the mean** ($2|\psi_1\rangle\langle\psi_1| - I$):  
     - Non-target states (`|00⟩`, `|01⟩`, `|10⟩`) go from $+\frac{1}{2}$ to $2(0.25) - 0.50 = 0$.  
     - Target state (`|11⟩`) goes from $-\frac{1}{2}$ to $2(0.25) - (-0.50) = +1$ (with a global $\pi$ phase shift visible on the Q-Sphere).

4. **Measurement**  
   - Measures `q[0]` and `q[1]` into the 2-bit classical register `c[2]`.

---

## 💻 OpenQASM 3.0 Source Code

```qasm
OPENQASM 3.0;
include "stdgates.inc";

qubit q;
bit c;

// 1. Create uniform superposition
h q;
h q;
barrier q;
barrier q;

// 2. Oracle: Mark target state |11>
cz q,q;
barrier q;
barrier q;

// 3. Diffuser: Inversion about the mean
h q;
h q;
x q;
x q;
cz q,q;
x q;
x q;
h q;
h q;
barrier q;
barrier q;

// 4. Measure qubits
c = measure q;
c = measure q;
```

---

## 📊 Key Observations & Results

- **Probabilities Histogram (1,024 Shots):** The outcome **`11`** appears with **100% probability** (1,024 out of 1,024 shots), confirming successful amplification in a single Grover iteration.
- **Q-Sphere Visualization:** Displays a single state dot at **`|11⟩`** colored red, indicating a phase angle of **$\pi$** (`180°`).
- **Role of Barriers:** `barrier` instructions visually and logically separate the initialization, oracle, diffuser, and measurement stages so the transpiler does not merge gates across algorithmic boundaries.
