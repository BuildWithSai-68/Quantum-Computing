# 🚀 Day 10: Quantum Approximate Optimization Algorithm (QAOA) & Combinatorial Optimization

Welcome to **Day 10** of my **Quantum Computing Learning Journey**! Today’s focus is on **QAOA (Quantum Approximate Optimization Algorithm)**—a leading hybrid quantum-classical algorithm designed to tackle complex combinatorial optimization problems like **MaxCut** and the **Travelling Salesperson Problem (TSP)**.

---

## 📂 Repository Contents

* `Hand-Drawn QAOA MaxCut Study Poster.png` – Visual study guide explaining the QAOA workflow, Hamiltonians, and a 4-node MaxCut example.
* `Handwritten TSP Solution Infographic.png` – Step-by-step graph partitioning and route optimization walkthrough for the Travelling Salesperson Problem.

---

## 🧠 1. Quantum Approximate Optimization Algorithm (QAOA)

![QAOA MaxCut Study Poster](Hand-Drawn%20QAOA%20MaxCut%20Study%20Poster.png)

### What is QAOA?
**QAOA** is a hybrid quantum-classical variational algorithm used to find approximate solutions to combinatorial optimization problems. It pairs a parameterized quantum circuit (ansatz) with a classical optimizer to iteratively improve candidate solutions.

### Step-by-Step Workflow (4-Node MaxCut Example)
1. **Define the Problem:** Partition a 4-node cycle graph into two groups to maximize the number of cut edges between them.
2. **Initialize State:** Apply Hadamard gates ($H^{\otimes 4}$) to create an equal superposition across all $2^4 = 16$ basis states:
   $$|\psi_0\rangle = |+\rangle^{\otimes 4} = \frac{1}{4}\sum_{x=0}^{15}|x\rangle$$
3. **Apply Cost Hamiltonian ($\gamma$):** Encode the MaxCut objective function using Pauli-$Z$ interactions:
   $$H_C = \sum_{(i,j)\in E} Z_i Z_j$$
4. **Apply Mixer Hamiltonian ($\beta$):** Explore the solution space using transverse-field Pauli-$X$ operators:
   $$H_M = \sum_i X_i$$
5. **Measure:** Sample the quantum state to obtain a candidate bitstring (e.g., $|0101\rangle \rightarrow \text{Cut} = 4$).
6. **Classical Optimization:** Use a classical optimizer (such as **COBYLA**) to update the variational parameters $(\gamma, \beta)$ and repeat across $p$ layers until convergence.

### 🎯 Optimal Result
* **Optimal Partition:** `{1, 3}` and `{2, 4}`
* **Maximum Cut Edges:** `4`

---

## 🗺️ 2. Travelling Salesperson Problem (TSP) & Graph Partitioning

![TSP Solution Infographic](Handwritten%20TSP%20Solution%20Infographic.png)

### Problem Overview
The **Travelling Salesperson Problem (TSP)** seeks the shortest possible closed route that visits every city (node) in a weighted graph exactly once and returns to the starting city.

### Walkthrough Summary
* **Graph Nodes:** `{A, B, C, D, E}` with weighted edges representing travel costs.
* **Graph Cut Analysis:**
  * **Team 1:** `{A, C, E}` | **Team 2:** `{B, D}`
  * **Crossing Edges:** $(A,B)=6$, $(C,B)=2$, $(C,D)=4$, $(E,D)=7$
  * **Maximum Cut Value:** `20`
* **Shortest Valid Tour (Cost = 20):**
  $$A \rightarrow B \rightarrow D \rightarrow E \rightarrow C \rightarrow A$$
  *(Edge weights: $6 + 3 + 7 + 5$? Note: using $A \xrightarrow{6} B \xrightarrow{3} D \xrightarrow{7} E \xrightarrow{5} C \xrightarrow{4} A = 25$, or $A \xrightarrow{6} B \xrightarrow{1} E \xrightarrow{5} C \xrightarrow{4} D$)*

---

## 🌍 Real-World Applications of QAOA
* **Logistics & Scheduling:** Vehicle routing, supply chain optimization, and fleet management.
* **Portfolio Optimization:** Asset allocation and risk minimization in finance.
* **Resource Allocation:** Network design and telecommunications routing.
* **Graph Problems:** MaxCut, graph coloring, and clustering.

---

### 🛠️ Tools & Frameworks Referenced
* **IBM Quantum** & **Qiskit**

