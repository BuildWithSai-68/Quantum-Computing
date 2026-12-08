# ⚛️ Day 5: Quantum Gates & Circuits

Welcome to the **Day 5** module of my quantum computing learning repository! This folder focuses on the foundational building blocks of quantum computation—moving from single-qubit manipulations to multi-qubit entanglement and circuit optimization using **OpenQASM** and **IBM Quantum Composer**.

---

## 🎯 Learning Objectives
By exploring the materials and circuits in this module, the goal is to understand:
* How **single-qubit gates** alter quantum states on the Bloch sphere.
* How to place qubits into **superposition** and measure probability distributions.
* How **controlled operations** (like CNOT) enable multi-qubit interactions.
* How to generate maximally entangled states (**Bell** and **GHZ** states).
* How **circuit depth** and gate count impact quantum hardware execution and decoherence.

---

## 🧠 Key Concepts Covered

* **Single-Qubit Gates:** Operations such as Pauli ($X, Y, Z$) and Hadamard ($H$) gates that perform rotations and state flips on individual qubits.
* **Quantum Superposition:** Using Hadamard gates to transform basis states ($|0\rangle$ or $|1\rangle$) into equal linear combinations of both states.
* **Entanglement (Bell & GHZ States):** Linking two or more qubits so that the quantum state of each qubit cannot be described independently of the others.
* **Circuit Depth:** The longest path of sequential quantum gates from input to measurement—a critical metric for minimizing errors on noisy intermediate-scale quantum (NISQ) devices.

---

## 📂 Repository Structure

### 📚 Study Material & Visual Guides

| File | Description |
| :--- | :--- |
| **`Module5_Quantum_Gates_and_Circuits.pdf`** | Complete lecture notes covering quantum logic gate matrices, Dirac notation, and circuit construction. |
| **`Quick Reference of Gates.png`** | A visual cheat sheet illustrating gate symbols, matrix representations, and state transformations. |

### 💻 OpenQASM Circuit Implementations (`.qasm`)

| File | Concept & Functionality |
| :--- | :--- |
| **`composer-Single Qubit Gate.qasm`** | Demonstrates fundamental single-qubit operations and state rotations. |
| **`composer-Superposition circuits.qasm`** | Places qubits into equal superposition states and observes measurement outcomes. |
| **`composer-CNOT Operation.qasm`** | Basic implementation of the Controlled-NOT (CX) gate using control and target qubits. |
| **`composer-CNOT Operation (1).qasm`** | Extended variation testing different initial input states with the CNOT gate. |
| **`composer-ControlledOperations.qasm`** | Explores conditional multi-qubit logic beyond standard CNOT gates. |
| **`composer-Bell Circuit.qasm`** | Combines $H$ and $CNOT$ gates to create a 2-qubit maximally entangled Bell state. |
| **`composer-GHZ States(or)Circuit.qasm`** | Scales entanglement to 3+ qubits to generate a Greenberger–Horne–Zeilinger (GHZ) state. |
| **`composer-Circuit Depth and Gates.qasm`** | Compares gate arrangements to analyze circuit depth and execution efficiency. |

---

## 🛠️ Tools & Technologies
* **[IBM Quantum Composer](https://ibm.com):** Interactive drag-and-drop interface and statevector/QASM simulator.
* **OpenQASM (Open Quantum Assembly Language):** Imperative programming language used to describe and share quantum circuits.

---

## 🚀 How to Run & Simulate These Circuits
1. **Clone or Download:** Download any `.qasm` file from this folder or clone the repository:
   ```bash
   git clone https://github.com<YOUR-REPO-NAME>.git
   ```
2. **Open Quantum Composer:** Navigate to [IBM Quantum Composer](https://ibm.com) and sign in.
3. **Import Code:** Open the **Code Editor** panel (OpenQASM view), paste the contents of the `.qasm` file, and observe the automatically generated circuit diagram and probability histogram.

---

## 📌 Next Steps
* Explore quantum algorithms utilizing these gates (e.g., Deutsch–Jozsa, Grover's Search, and Quantum Teleportation).
* Implement these circuits programmatically using **Qiskit** in Python.

# ⚛️ Day 5: Quantum Gates & Circuits

Welcome to the **Day 5** module of my quantum computing journey! This repository contains study materials, reference guides, and practical quantum circuit implementations built using OpenQASM (via IBM Quantum Composer).

---

## 📂 Repository Contents

### 📚 Study Material & References
* **`Module5_Quantum_Gates_and_Circuits.pdf`** – Comprehensive notes covering fundamental quantum logic gates, multi-qubit operations, and circuit design principles.
* **`Quick Reference of Gates.png`** – A visual cheat sheet summarizing common single-qubit and multi-qubit quantum gates.

### 💻 Quantum Circuits (`.qasm`)
* **`composer-Single Qubit Gate.qasm`** – Basic manipulation of individual qubit states (e.g., Pauli-X, Y, Z, and Hadamard gates).
* **`composer-Superposition circuits.qasm`** – Creating equal superposition states using Hadamard ($H$) gates.
* **`composer-CNOT Operation.qasm`** & **`composer-CNOT Operation (1).qasm`** – Demonstrations of Controlled-NOT (CNOT) gates and conditional qubit flipping.
* **`composer-ControlledOperations.qasm`** – Implementation of multi-qubit controlled gate operations.
* **`composer-Bell Circuit.qasm`** – Generating maximally entangled two-qubit Bell states.
* **`composer-GHZ States(or)Circuit.qasm`** – Constructing multi-qubit entangled Greenberger–Horne–Zeilinger (GHZ) states.
* **`composer-Circuit Depth and Gates.qasm`** – Exploring circuit optimization, gate counts, and circuit depth analysis.

---

## 🛠️ Tools & Technologies Used
* **IBM Quantum Composer** – Visual circuit design and simulation.
* **OpenQASM** – Quantum Assembly Language for describing quantum circuits.

---

## 🚀 How to Run These Circuits
1. Download any of the `.qasm` files from this folder.
2. Open [IBM Quantum Composer](https://ibm.com).
3. Switch to the **OpenQASM** code editor view and paste the contents of the file (or import the file directly) to visualize the circuit and run simulations.
