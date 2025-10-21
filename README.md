# Simulation of a Sustainable Automated Aquaculture System

This project is a MATLAB-based simulation of a Recirculating Aquaculture System (RAS). The simulation models the dynamics of dissolved oxygen, pH, and temperature, and uses feedback control to maintain optimal water quality for sustainable aquaculture.

## Features

*   **Dynamic Modeling:** Simulates the core water quality parameters in an aquaculture system:
    *   Dissolved Oxygen (DO)
    *   pH
    *   Temperature
*   **Control Systems:**
    *   A **PID controller** regulates the dissolved oxygen level by adjusting aeration.
    *   A **relay (bang-bang) controller** manages the pH by activating a CO2 scrubber.
    *   A **relay controller** controls temperature by managing the intake of fresh water.
*   **Sustainability Analysis:**
    *   Estimates water efficiency by tracking fresh water usage versus recycled water.
    *   Estimates energy consumption of the aeration system.

## How to Run the Simulation

1.  **Prerequisites:**
    *   MATLAB
    *   Simulink (required to run the `oxygen_sim.slx` model)
2.  **Execute the Simulation:**
    1.  Open MATLAB.
    2.  Navigate to the project directory.
    3.  Open the `simulate.m` script.
    4.  Run the script.

The script will execute the simulation, generate plots of the state variables and control signals, and print the water and energy efficiency results to the console.

## File Descriptions

*   `simulate.m`: The main script to run the simulation.
*   `init.m`: Initializes all the parameters and initial conditions for the simulation.
*   `aquaculture_odes.m`: A function that defines the system of ordinary differential equations (ODEs) governing the aquaculture environment.
*   `oxygen_sim.slx`: A Simulink model that provides an alternative way to simulate and visualize the oxygen dynamics with a PID controller.
*   `state_plot.png`: Output plot showing the time evolution of dissolved oxygen, pH, and temperature.
*   `relay_control_plot.png`: Output plot showing the behavior of the relay controllers for the CO2 scrubber and water valve.
*   `pid_output_plot.png`: Output plot showing the output of the PID controller for aeration.
*   `Project description.pdf` & `ProjectReport_Sustainable_Automated_Aquaculture_System.pdf`: Documents providing detailed information about the project.

## System Model

The simulation is based on a set of coupled ordinary differential equations (ODEs) that describe the rates of change of dissolved oxygen, pH, and temperature. These are influenced by factors such as fish biomass, aeration, water exchange, and biological processes. The controllers are designed to counteract deviations from their setpoints and maintain a stable environment for the fish.
