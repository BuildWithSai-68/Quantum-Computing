## Quantum Algorithms Overview

This section outlines the core quantum algorithms featured in the poster, covering foundational oracle-based methods, search and factoring algorithms, and near-term hybrid approaches.

![Quantum Algorithms Poster](./poster-filename.png)
*(Replace `./poster-filename.png` with the actual path/filename of your poster image)*

### Algorithms Summary

| Algorithm | Category | Main Purpose | Key Quantum Advantage |
| :--- | :--- | :--- | :--- |
| **Deutsch–Jozsa** | Query / Oracle | Identifies whether a black-box function is constant or balanced | Solves in 1 query instead of $2^{n-1} + 1$ classical queries |
| **Bernstein–Vazirani** | Query / Oracle | Finds a hidden binary string encoded in a function | Recovers an $n$-bit string in 1 query vs. $n$ classical queries |
| **Grover's Search** | Amplitude Amplification | Searches an unsorted database for a marked item | Quadratic speedup ($O(\sqrt{N})$ vs. $O(N)$ classical search) |
| **Simon's Algorithm** | Period Finding | Identifies a hidden XOR period ($s$) of a 2-to-1 function | Exponential speedup over classical probabilistic algorithms |
| **Shor's Algorithm** | Number Theory / Period Finding | Factors large composite integers into primes | Exponential speedup over known classical factoring methods |
| **VQE** *(Variational Quantum Eigensolver)* | Hybrid Quantum-Classical | Finds the approximate ground-state energy of a molecule or system | Optimized for noisy intermediate-scale quantum (NISQ) devices |
| **QAOA** *(Quantum Approximate Optimization Algorithm)* | Hybrid Quantum-Classical | Solves combinatorial optimization problems | Approximates optimal solutions on near-term quantum hardware |

### Key Takeaways

* **Oracle-Based Algorithms (`Deutsch–Jozsa`, `Bernstein–Vazirani`, `Simon's`):** Use superposition and quantum interference to extract global function properties with exponentially or polynomially fewer queries than classical logic.
* **Search & Factorization (`Grover's`, `Shor's`):** Demonstrate major theoretical speedups for unstructured search and integer factorization (via Quantum Fourier Transform).
* **Hybrid NISQ Algorithms (`VQE`, `QAOA`):** Combine parameterized quantum circuits with classical optimization loops to solve chemistry and combinatorial problems on current quantum hardware.

# ⚛️ Quantum Computing Circuits in OpenQASM 3.0

A curated collection of **20 fundamental quantum computing experiments** written in **OpenQASM 3.0** (`stdgates.inc`). These circuits demonstrate core quantum mechanics concepts—including superposition, entanglement, phase manipulation, multi-qubit controlled operations, and quantum interference—designed for execution on simulators or real quantum hardware (such as the IBM Quantum Platform).

---

## 📋 Overview of Quantum Concepts Covered

* **State Preparation & Basis Gates:** Pauli-X (`x`) gates to initialize specific binary states (`|10⟩`, `|11⟩`, `|101⟩`, `|111⟩`).
* **Superposition & Interference:** Hadamard (`h`) gates for equal superposition and double-Hadamard interference demonstrations.
* **Phase & Bloch Sphere Rotations:** Pauli-Z (`z`), `rx`, `ry`, and controlled rotations (`cry`).
* **Quantum Entanglement:** Two-qubit Bell states, three-qubit GHZ states, and four-qubit GHZ states using `h` and `cx` (CNOT) gates.
* **Multi-Qubit Controlled Logic:** Controlled-Z (`cz`), `swap`, and three-qubit Toffoli (`ccx`) gates.

---

## 🧪 Circuit Catalog

### 1. Basic State Preparation & Single-Qubit Gates

| # | Experiment | Gates Used | Description |
| :--- | :--- | :--- | :--- |
| **01** | **Quantum Coin-Toss** | `h` | Applies Hadamard gates to 2 qubits to create an equal superposition. |
| **02** | **Prepare `\|10⟩` State** | `x` | Flips the first qubit to `\|1⟩` while keeping the second at `\|0⟩`. |
| **04** | **Prepare `\|11⟩` State** | `x` | Applies Pauli-X gates to both qubits to initialize `\|11⟩`. |
| **07** | **Phase Flip (`Z` Gate)** | `h`, `z` | Creates superposition and flips the phase of `\|1⟩` without altering measurement probabilities. |
| **08** | **Bloch Sphere Rotations** | `rx`, `ry` | Rotates `q[0]` by 90° (π/2) around the X-axis and `q[1]` by 180° (π) around the Y-axis. |
| **09** | **Quantum Interference** | `h` | Applies consecutive Hadamard gates on `q[0]` to demonstrate constructive/destructive interference. |
| **12** | **Prepare `\|101⟩` State** | `x` | Initializes a 3-qubit register into the binary state `101`. |
| **16** | **Bit Inversion (`\|000⟩` → `\|111⟩`)** | `x` | Reverses all three qubits from ground state to `\|111⟩`. |

### 2. Multi-Qubit Gates & Controlled Operations

| # | Experiment | Gates Used | Description |
| :--- | :--- | :--- | :--- |
| **05** | **Controlled-NOT (CNOT)** | `x`, `cx` | Flips the target qubit (`q[1]`) only when the control qubit (`q[0]`) is `\|1⟩`. |
| **06** | **Quantum Register SWAP** | `x`, `swap` | Exchanges the quantum states between `q[0]` and `q[1]`. |
| **11** | **Controlled-RY Rotation** | `x`, `cry` | Rotates `q[1]` around the Y-axis by π/2 controlled by `q[0]`. |
| **13** | **Controlled-Z Phase Flip** | `h`, `cz` | Applies a conditional phase flip when both qubits are in `\|1⟩`. |
| **14** | **Toffoli Gate (CCNOT)** | `x`, `ccx` | Flips target `q[2]` only when both control qubits (`q[0]`, `q[1]`) are `\|1⟩`. |
| **18** | **Superposition + Controlled Phase** | `h`, `cz` | Places 2 qubits in superposition followed by a `cz` phase operation. |
| **20** | **3-Qubit Cluster / Phase Chain** | `h`, `cz` | Creates 3-qubit superposition with `cz` links between `(q[0], q[1])` and `(q[1], q[2])`. |

### 3. Quantum Entanglement (Bell & GHZ States)

| # | Experiment | Gates Used | Description |
| :--- | :--- | :--- | :--- |
| **03** | **2-Qubit Bell State** | `h`, `cx` | Generates a maximally entangled two-qubit Bell state (\(\Vert{}\Phi^+\rangle\)). |
| **10** | **3-Qubit GHZ State** | `h`, `cx` | Entangles three qubits into a Greenberger–Horne–Zeilinger (GHZ) state. |
| **15** | **4-Qubit GHZ State** | `h`, `cx` | Scales entanglement across four qubits for multi-party quantum communication. |
| **17** | **Superposition & Entanglement Circuit** | `h`, `x`, `cx` | Combines basis state flipping, superposition, and CNOT entanglement with basis transformation. |
| **19** | **Entanglement via Controlled-Z** | `h`, `cz` | Generates a two-qubit entangled state using `cz` and Hadamard gates instead of CNOT. |

---

## 💻 Sample OpenQASM 3.0 Code

### Bell State Entanglement (Circuit #03)
```qasm
OPENQASM 3.0;
include "stdgates.inc";

qubit[2] q;
bit[2] c;

h q[0];
cx q[0], q[1];

c = measure q;
```

### 3-Qubit GHZ State (Circuit #10)
```qasm
OPENQASM 3.0;
include "stdgates.inc";

qubit[3] q;
bit[3] c;

h q[0];
cx q[0], q[1];
cx q[0], q[2];

c = measure q;
```

---

## 🚀 How to Run These Circuits

1. **IBM Quantum Composer / Lab:**
   * Open [IBM Quantum Platform](https://ibm.com).
   * Launch **Quantum Composer** or a Qiskit Jupyter environment.
   * Switch the code editor to **OpenQASM 3.0**, paste any circuit code, and run it on `ibmq_qasm_simulator` or an available QPU.
2. **Local Execution with Qiskit (Python):**
   ```python
   from qiskit import qasm3
   from qiskit_aer import AerSimulator

   with open("circuit.qasm", "r") as file:
       qc = qasm3.loads(file.read())

   simulator = AerSimulator()
   result = simulator.run(qc, shots=1024).result()
   print(result.get_counts())
   ```

