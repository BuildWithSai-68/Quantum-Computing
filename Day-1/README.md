Day 1: Introduction to Quantum Computing
Today I started learning the fundamentals of Quantum Computing—how it differs from classical computing. How the actual quantum computer will be and i have seen what is there in the IBM quantum platform.

1. Actual Quantum Computer: Appearance & Key Parts
An actual superconducting quantum computer looks like a golden chandelier hanging inside a large white cylindrical tank. Most of this structure is an extreme cooling system designed to keep the quantum chip near absolute zero (-273.13°C), protecting qubits from heat and external interference.

Actual Quantum Computer
![Actual Quantum Computer](Quantum_Computer.jpeg)
Main Parts Visible:

Dilution Refrigerator (The Gold Chandelier): Multi-layered gold-plated copper plates and supports that cool the system down in stages.
Cryogenic Wiring: Thin coaxial cables winding down the frame to carry microwave control signals to the chip and return measurement results.
Quantum Processor (QPU): The tiny chip mounted at the very bottom (the coldest point) where the actual qubits are located.
Outer Cryogenic Shield: The cylindrical casing that encloses the chandelier to block magnetic fields, light, and heat.
2. What I Saw on the IBM Quantum Platform
The IBM Quantum Platform is a cloud workspace where users can design quantum circuits visually or with code and run them on simulators or real IBM quantum hardware.

IBM Quantum Platform
![IBM Quantum Platform](IBM_Quantum_Platform.jpeg)
Key Sections Explored:

Circuit Composer (Where Circuits Are Built): A drag-and-drop visual grid with horizontal lines representing qubits (q[0], q[1], etc.) and classical bits (c).
Code Editor / Qiskit Workspace (Where Code Is Written): The programming area where Python and Qiskit code is written to build and run quantum circuits programmatically (and see live code generated alongside visual circuits).
Quantum Gates Panel: The toolbar of available gate icons (such as H, X, Z, CX, and Measurement) that can be placed onto qubit wires to manipulate their states.
How Bits Are Changed: Instead of static 0s and 1s, qubits start at |0⟩ and are modified by placing gates along the wire before a final measurement converts them into classical 0 or 1 outputs.
Bloch Sphere & State Visualizations: The live 3D sphere and probability graphs on the platform that visually show how a qubit's state (|0⟩ at the top pole, |1⟩ at the bottom pole, or points in between) shifts as gates are added.
