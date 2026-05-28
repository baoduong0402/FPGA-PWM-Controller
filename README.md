# FPGA-Based Pulse Width Modulation (PWM) Controller

## 📌 Project Overview
Designed and implemented a highly modular, real-time Pulse Width Modulation (PWM) controller from scratch using **Verilog HDL**. The system dynamically adjusts the Duty Cycle and Period via physical push-buttons, targeting the **Cyclone V SoC FPGA (DE10-Standard)**.

## 🚀 Key Features
* **10ms Digital Debounce FSM:** Eliminates mechanical contact bounce to ensure glitch-free parameter updates.
* **Synchronous Architecture:** Utilizes a tick-enable clock prescaler to maintain a strict single 50 MHz clock domain, entirely avoiding Clock-Domain Crossing (CDC) issues.
* **Arithmetic Saturation Logic:** Hardware-level protection preventing register overflow/underflow during dynamic adjustments.
* **High Efficiency:** Synthesized design consumes less than 1% of the total Adaptive Logic Modules (ALMs) with Positive Slack in Static Timing Analysis.

## 🛠️ Hardware Architecture
*(Hình ảnh Sơ đồ khối tổng thể)*
![Top-Level Architecture](blockdiagram.drawio.png)

## 🖥️ Synthesized RTL Schematic
*(Hình ảnh Mạch RTL)*
![RTL Schematic](rtl-viewer.png)

## 📊 Functional Verification
*(Hình ảnh Waveform ModelSim)*
![Simulation Waveform](zoom%20between%20cursors.png)

## 🧰 Tools & Technologies
* **HDL:** Verilog
* **Logic Synthesis & STA:** Intel Quartus Prime
* **Verification:** ModelSim
* **Target Device:** Altera Cyclone V (DE10-Standard)
