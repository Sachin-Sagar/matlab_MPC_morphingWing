# Control of a Camber Morphing Wing (DCVC)

This repository contains the MATLAB/Simulink source code and experimental framework for the aeroelastic modeling and control of a **Double Corrugated Variable Camber (DCVC)** morphing wing. This work was developed as part of a Bachelor Thesis Project (BTP) at IIT Madras, supported by a research grant from **DRDO**.

## Project Motivation
Traditional aircraft use discrete control surfaces (flaps, slats) which introduce aerodynamic inefficiencies due to flow separation at high angles of attack. Active camber morphing provides a seamless alternative, altering airfoil geometry without discontinuities, leading to improved fuel efficiency and maneuverability for UAVs.

## Key Objectives
- **Aeroelastic Modeling:** Derivation of equations of motion using Hamilton's Principle and quasi-steady aerodynamic loads.
- **Structural Analysis:** Modal analysis of the DCVC structure, approximated using cantilever beam modes.
- **Control Design:** Implementation of a **Model Predictive Controller (MPC)** for shape control and flutter suppression.
- **State Estimation:** A **Kalman Filter** is employed for full-state feedback using video-based image processing measurements.
- **System Identification:** Experimental characterization of the DC motor/servo actuation system.

## Repository Structure

### 1. `control_design/`
MATLAB Live Scripts (`.mlx`) for various MPC strategies.
- `Cons_MPC.mlx`: Main constrained MPC implementation.
- `cons_MPC_withKF.mlx`: MPC integrated with a Kalman Filter state estimator.
- `modal_DoF.mat`: Pre-computed modal state-space model used for control simulations.

### 2. `aeroelastic_simulation/`
Symbolic derivations and numerical simulations of the wing's temporal dynamics.
- `full_state.mlx`: Base model for aeroelastic simulation.
- `reduced_state.mlx`: Linearized and reduced-order models for control analysis.
- `symblollic_full_state.mlx`: Symbolic derivation of the equations of motion.

### 3. `actuator_system_id/`
Tools for identifying the transfer function of the actuation system.
- `IOdata.m`: Data acquisition script for Arduino-based feedback.
- `Arduino IDE/`: Firmware for the Arduino Mega 2560 to handle PWM control and encoder reading.

### 4. `modal_analysis/`
Scripts for computing vibration modes.
- `cantelever_modes.m`: Computation of mode shapes using Ritz/Galerkin basis functions.

### 5. `aerodynamic_analysis/`
Airfoil geometry and aerodynamic data processing.
- `get_camberline.mlx`: Extracts the mean camber line of the morphed NACA 641612 airfoil.
- `*.dat`: Airfoil coordinate data.

### 6. `experimental_validation/`
- `weebplot.mlx`: Comparison of simulation results with experimental wind tunnel data.

## Prerequisites
- MATLAB (R2022b or later)
- Control System Toolbox
- Symbolic Math Toolbox
- Optimization Toolbox (for MPC)
- Arduino Support Package for MATLAB

## Getting Started
1. Clone the repository.
2. Add all folders to your MATLAB path.
3. Open `aeroelastic_simulation/full_state.mlx` to run the baseline dynamics simulation.
4. Run `control_design/Cons_MPC.mlx` to simulate the morphing control performance.

## Authors
- **Sachin Sagar** (ME19B159)
- Guided by: **Prof. Shaikh Faruque Ali** and **Prof. Ratna Kumar Annabattula**
- Department of Mechanical Engineering, IIT Madras (2023-24)

## License
This project is for academic and research purposes. Please cite the associated BTP report if using this code.
"# matlab_MPC_morphingWing" 
