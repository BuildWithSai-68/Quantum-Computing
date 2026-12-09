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

