
# Power System Simulation Project (ETAP and MATLAB)
---

## 1. Project Introduction

This project presents detailed **modeling and analysis of a 9-bus electrical power system**, utilizing **MATLAB** for theoretical simulations and **ETAP** for industrial-grade validation. The study illustrates the process of comprehensive network modeling, mathematical formulation, simulation of load flow under variable load conditions, and detailed result comparison between academic and engineering-standard environments.

---

## 2. Network Diagram

The following schematic illustrates the network topology, including three generators, multiple loads, and their connectivity via transmission lines and transformers.
<p align="center">
<img width="716" height="442" alt="network diagram" src="https://github.com/user-attachments/assets/adf99bfa-8fe5-4cba-bc8f-0440e07365d4" />

---

## 3. Network Data

Comprehensive data for all transmission lines, generators, and transformers are collected as below, reflecting actual system values used in both simulation environments.

### Lines Data Table
<p align="center">
<img width="736" height="242" alt="lines data" src="https://github.com/user-attachments/assets/6b4a8035-4498-4d57-8cc1-10d8588192e2" />

### Generators & Transformers Data Table
<p align="center">
<img width="741" height="284" alt="gentrafo data" src="https://github.com/user-attachments/assets/3222eba9-f984-41eb-bbd4-b1718e5cc619" />

---

## 4. Load Types and Profiles

The modeled network contains distinct types of loads:
- **Fixed plant auxiliary loads** (Load2, Load9) are always constant and represent the internal consumption of generator stations (PVB).
- **Time-varying residential loads** (Load3, Load4) follow a stepwise 24-hour profile typical of domestic demand.
- **Time-varying industrial load** (Load7) follows its own industrial 24-hour profile.

### Residential Load Profile Figure

<p align="center">
<img width="730" height="257" alt="residential-profile" src="https://github.com/user-attachments/assets/84a78658-d5c4-44ce-acb6-aadd95e521c9" />

**Figure 2. Stepwise residential load profile over 24 hours.**

### Industrial Load Profile Figure

<p align="center">
<img width="723" height="258" alt="industrial-profile" src="https://github.com/user-attachments/assets/e38bd103-43d9-4752-858d-bd8101a7e71b" />

**Figure 3. Stepwise industrial load profile over 24 hours.**

---

## 5. MATLAB Implementation

### Overview

Detailed system data are encoded in MATLAB arrays for **buses**, **lines**, **generators**, and **transformers**. The simulation leverages these structures to compute the system's performance at various load levels.

### Bus Data Sample Code

Network bus specifications are coded as follows, using the standard format for bus type, voltage setpoints, generation, loads, and constraints:

<p align="center">
<img width="522" height="168" alt="busdata" src="https://github.com/user-attachments/assets/d81e4660-3e88-4fe7-b812-c290abff173f" />

### Line Data Sample Code

Transmission line and transformer data (including connection, electrical parameters, and tap settings) are stored as:

<p align="center">
<img width="463" height="246" alt="linedata" src="https://github.com/user-attachments/assets/26fbd54b-72ce-4ac1-a46f-6b2b37652e5e" />

---

### Ybus Matrix and Its Role

#### Definition and Importance

The **bus admittance matrix, Ybus**, is central to power system calculations, encapsulating the electrical connectivity and admittance structure of the entire network. Constructing an accurate Ybus is critical for correct analysis of network voltages, power flow, and losses.

#### Construction in This Project

Ybus is constructed numerically in MATLAB based on the network's configuration and device parameters (`busdata`, `linedata`). The formulation includes:
- Summing series admittances of all connected lines for diagonal elements (self-admittance).
- Including mutual admittances for all linked bus pairs (off-diagonal).
- Considering transformer tap ratios and shunt admittances as necessary.

The implemented MATLAB code section for Ybus calculation:

```matlab
Ybus = Ybus_matrix();
disp(Ybus)
```

A sample of the computed Ybus output (complex, 9x9 matrix):

```
    0.0000 + 0.0171i   ...   ...
    ...                 ...
```

(The complete Ybus matrix and code are available in the public repository.)

#### Utilization

- Ybus is the foundation for load flow algorithms (e.g., Gauss-Seidel, Newton-Raphson), facilitating fast and accurate calculation of bus voltages and power injections.
- Accurate Ybus construction ensures consistent, transparent, and reproducible simulation results.

---
## 6. Simulation in ETAP

The modeled network configuration, including proper assignment of all static and dynamic loads, was **implemented in ETAP**. Multiple time-based load flow studies were performed to validate the MATLAB simulation results and to ensure alignment with industrial standards.

<p align="center">
<img width="674" height="445" alt="etap-setup" src="https://github.com/user-attachments/assets/03e9d43f-dd14-46a1-ad0d-84903832c3c2" />

---
## 7. Time-Based Load Flow Scenarios

To illustrate the impact of time-varying loads, three distinct operational scenarios based on residential and industrial profiles (using student ID: a=3, b=2) were simulated.

### 7.1 Load Flow Calculation at Hour 3

**Load Assignments:**
- L2 = L9 = 2.7 + j1.4 (Auxiliary Loads)
- L3 = L4 = 6 + j6 (Residential Load)
- L7 = 3 + j6 (Industrial Load)

<p align="center">
<img width="674" height="388" alt="hour3-lf" src="https://github.com/user-attachments/assets/017c63e0-73b9-4d72-a98f-320a0f455639" />

*Figure 4. Network results for hour 3 load assignment.*  
_See [LF_3.pdf](LF_3.pdf) for detailed output._

---

### 7.2 Load Flow Calculation at Hour 12

**Load Assignments:**
- L2 = L9 = 2.7 + j1.4
- L3 = L4 = 21 + j24
- L7 = 24 + j24
  
<p align="center">
<img width="673" height="390" alt="image" src="https://github.com/user-attachments/assets/34f18901-1b97-4fe6-b544-e0cf9acb43b5" />

*Figure 5. Network results for hour 12 load assignment.*  
_See [LF_12.pdf](LF_12.pdf) for detailed output._

---

### 7.3 Load Flow Calculation at Hour 14

**Load Assignments:**
- L2 = L9 = 2.7 + j1.4
- L3 = L4 = 15 + j28
- L7 = 18 + j28

<p align="center">
<img width="675" height="398" alt="hour14-lf" src="https://github.com/user-attachments/assets/0059a0c1-ed47-4215-89d3-f68d24cfebd9" />

*Figure 6. Network results for hour 14 load assignment.*  
_See [LF_14.pdf](LF_14.pdf) for detailed output._

---

### 7.4 Load Profiles Used

All assignments for residential and industrial loads are extracted directly from the 24-hour load profile figures in Section 4.

---

## 8. Results & Analysis

### Comparative Assessment

Both MATLAB and ETAP results were carefully compared, covering:
- Bus voltage magnitude and angles under all three scenarios.
- Power flow and losses on key lines.
- Consistency checks for convergence and boundary conditions.

**Key findings:**
- Voltage profiles, line power flows, and total system losses match closely between MATLAB simulations and ETAP results, confirming the validity of the network modeling and algorithmic approach.

Full details and data tables are included in the PDF report files provided.

---

## 9. How to Run Project

1. Open the provided MATLAB `.m` files for network modeling and simulation.
2. Set up network parameters as per sections 3 and 4.
3. Execute the main file to compute Ybus and perform load flow for desired hour.
4. For ETAP verification, import network data and configure load profiles as illustrated in section 7.

---

**For further technical details or reproduction queries, refer to the original project report or contact the author.**

