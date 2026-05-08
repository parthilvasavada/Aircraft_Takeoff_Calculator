# Aircraft Takeoff Performance Calculator Using MATLAB

## Overview

This project is a MATLAB-based aerospace engineering analysis tool developed to estimate aircraft takeoff velocity and runway distance using simplified aircraft performance equations.

The project also performs parametric studies to analyse the effect of:
- Aircraft mass
- Engine thrust
- Wing area
- Lift coefficient

on takeoff performance.

---

## Features

- Takeoff velocity estimation
- Takeoff distance estimation
- Parametric performance analysis
- Engineering data visualization
- MATLAB-generated plots
- Exported graph images

---

## Engineering Equations Used

Lift Equation:

L = 0.5 * rho * V^2 * S * CL

Takeoff Velocity:

V_to = sqrt((2 * W) / (rho * S * CL))

Acceleration:

a = T / m

Takeoff Distance:

s = V^2 / (2 * a)

---

## MATLAB Concepts Used

- Variables
- Arrays
- Loops
- User input
- Plotting
- Figure exporting
- Engineering scripting

---

## Generated Graphs

### Aircraft Mass vs Takeoff Distance

![Weight Graph](images/weight_vs_distance.png)

### Engine Thrust vs Takeoff Distance

![Thrust Graph](images/thrust_vs_distance.png)

### Wing Area vs Takeoff Velocity

![Wing Area Graph](images/wingarea_vs_velocity.png)


---

## Assumptions

- Sea-level standard atmosphere
- Constant engine thrust
- Neglecting aerodynamic drag
- Neglecting rolling resistance
- Straight runway condition

---

## Software Used

- MATLAB Online

---

## Author

Parthil Jaimit Vasavada
