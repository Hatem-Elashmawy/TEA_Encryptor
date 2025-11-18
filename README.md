# TEA Encryptor – Hardware Implementation in VHDL

This repository contains a hardware implementation of the **Tiny Encryption Algorithm (TEA)** developed as part of the course **Hardware and Embedded Security** at the **University of Pisa**.

The project implements the TEA block cipher in **VHDL**, using **Quartus Prime** for synthesis and **ModelSim** for simulation and functional verification. It includes the encryption datapath, control logic, testbenches, and the complete project documentation delivered during the course.

---

## 🔐 Tiny Encryption Algorithm (TEA)

The **Tiny Encryption Algorithm (TEA)** is a lightweight symmetric-key block cipher known for its simplicity and efficiency.  
Main characteristics:

- **Block size:** 64 bits  
- **Key size:** 128 bits  
- **Structure:** Feistel network  
- **Rounds:** 32 cycles (64 half-rounds)  
- **Design goals:** simplicity, small hardware footprint, high speed in constrained environments  

This project focuses on a hardware-oriented implementation suitable for FPGA synthesis.

---

## 🧩 Project Features

- ✅ VHDL implementation of the TEA encryption core  
- ✅ Iterative datapath and control unit  
- ✅ 64-bit plaintext and ciphertext blocks  
- ✅ 128-bit key interface  
- ✅ Well-structured architecture (datapath, control, registers)  
- ✅ Testbench for functional verification  
- ✅ ModelSim simulation setup with waveforms  
- ✅ Quartus Prime project for synthesis  
- ✅ Fully documented design process  
- ✅ Organized project environment following academic guidelines  

---

## 📁 Repository Structure

```text
TEA_Encryptor/
├── doc/                    # Project documentation, specifications, reports
│   ├── project_rules.pdf
│   ├── project_specs.pdf
│   ├── work_env_guide.pdf
│   ├── TEA_report.pdf (or similar)
│   └── images/            # Screenshots and figures
├── model/                  # VHDL source files (datapath, control, registers)
├── tb/                     # VHDL testbench files
├── quartus/                # Quartus Prime project files for synthesis
├── modelsim/               # ModelSim simulation setup
├── some screenshots/       # Additional images or results
├── README.md               # This file
└── .gitignore              # Ignore build/system files

🛠️ Tools Required

To open, simulate, or synthesize this project you will need:
	•	Quartus Prime (Lite or Standard)
	•	ModelSim / QuestaSim
	•	VHDL-compatible FPGA development environment
	•	Basic understanding of digital design principles


🚀 How to Run the Project

1. Quartus Prime (Synthesis)
	1.	Open Quartus Prime
	2.	Load the project file from the quartus/ directory
	3.	Check the top-level entity
	4.	Run:
	•	Analysis & Elaboration
	•	Compile Design
	5.	(Optional) Assign FPGA device under Assignments → Device

2. ModelSim (Simulation)
	1.	Open ModelSim
	2.	Create or load the simulation project from the modelsim/ folder
	3.	Add VHDL files from:
	•	model/
	•	tb/
	4.	Compile all
	5.	Set the testbench as top-level
	6.	Run simulation and inspect waveforms

⸻

📄 Documentation

All official documentation is located in the doc/ folder:
	•	Project rules
	•	Project specifications
	•	Environment setup guide
	•	Final report describing:
	•	Architecture
	•	Design decisions
	•	Simulation results
	•	Testbench behavior

⸻

📌 Future Improvements

Possible enhancements:
	•	Add decryption module
	•	Add parameterizable rounds
	•	Integrate a simple communication interface
	•	Map the design to a real FPGA board for hardware testing
	•	Perform timing and area optimization

⸻

👤 Author

Hatem Elashmawy
Course: Hardware and Embedded Security
University of Pisa

⚠️ Disclaimer

This implementation is intended for academic purposes only.
TEA has known cryptographic weaknesses and should not be used in secure production environments.