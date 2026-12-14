## Iterative Quantum Phase Estimation (IQPE) — OpenQASM 3.0

This implementation demonstrates **Iterative Quantum Phase Estimation (IQPE)** written in **OpenQASM 3.0**. Unlike standard Quantum Phase Estimation (QPE), which requires a dedicated register of $n$ counting qubits, IQPE extracts phase bits sequentially using a **single reusable counting qubit** (`count[0]`) via mid-circuit measurements, qubit resets, and classical feed-forward control.

---

### 1. Circuit Architecture & Registers

* **`qubit[1] count`**: A single counting (ancilla) qubit reused across four iterative stages to extract each bit of the estimated phase.
* **`qubit[4] q`**: A 4-qubit target register initialized to the state $|0001\rangle$ via an `X` gate on `q[0]`.
* **`bit[4] c`**: A 4-bit classical register storing the phase readout (`c[0]` through `c[3]`) from least significant to most significant bit.

---

### 2. Unitary Operator ($U$)

The controlled unitary $U$ performs a **4-qubit cyclic permutation (bit-shift)** using a cascade of controlled-SWAP (Fredkin) gates:
```qasm
ctrl @ swap count[0], q[2], q[3];
ctrl @ swap count[0], q[1], q[2];
ctrl @ swap count[0], q[0], q[1];
```
* Applying $U$ four times returns the target register to its original state ($U^4 = I$), giving eigenvalues $e^{2\pi i \phi}$ with phases $\phi \in \{0, \frac{1}{4}, \frac{1}{2}, \frac{3}{4}\}$.
* Because $U^4 = I$ and $U^8 = I$, the higher-order controlled-$U^{2^k}$ powers ($U^8$ and $U^4$) simplify to the identity operation.

---

### 3. Step-by-Step Execution Flow

1. **Target State Preparation**: Applies `x q[0]` to prepare the eigenstate superposition input $|0001\rangle$ on the target register.
2. **Iteration 1 — Extracting `c[0]` ($U^8 = I$)**:
   * Places `count[0]` into superposition with `h count[0]`.
   * Since $U^8 = I$, no controlled-SWAP gates are needed; applies `h count[0]` and measures into `c[0]`.
3. **Iteration 2 — Extracting `c[1]` ($U^4 = I$)**:
   * Resets `count[0]` (`reset count[0]`), applies Hadamard gates, and measures into `c[1]`.
4. **Iteration 3 — Extracting `c[2]` ($U^2$)**:
   * Resets `count[0]`, applies `h count[0]`, and executes two consecutive controlled-shift blocks ($U^2$).
   * Applies `h count[0]` and measures the result into `c[2]`.
5. **Iteration 4 — Extracting `c[3]` ($U^1$) with Classical Feed-Forward**:
   * Resets `count[0]`, applies `h count[0]`, and executes a single controlled-shift block ($U^1$).
   * Uses **dynamic classical feed-forward** (`if (c[2] == true)`) to apply a conditional inverse phase correction `p(-pi / 2)` before the final Hadamard and measurement into `c[3]`.

---

### 4. Key OpenQASM 3.0 Features Highlighted

* **Dynamic Mid-Circuit Reset (`reset count[0]`)**: Reuses hardware qubits across iterations to reduce qubit overhead.
* **Gate Modifiers (`ctrl @ swap`)**: Cleanly expresses Fredkin (controlled-SWAP) gates natively.
* **Real-Time Classical Control (`if (c[2] == true)`)**: Applies conditional phase shifts (`p(-pi / 2)`) based on prior measurement outcomes to perform the inverse Quantum Fourier Transform (QFT) iteratively.

