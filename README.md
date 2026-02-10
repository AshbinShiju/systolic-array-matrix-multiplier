# Systolic Array Matrix Multiplier

> A parameterized Verilog implementation of a 4x4 Systolic Array for signed matrix multiplication using an Output Stationary architecture.

## Overview
This project contains a synthesized Verilog design for a **Systolic Array** accelerator. It performs matrix multiplication ($C = A \times B$) using a grid of Processing Elements (PEs) that operate in parallel. The design features an **Output Stationary** architecture, where partial sums are accumulated locally within each PE while input data flows horizontally (Matrix A) and vertically (Matrix B).

## Key Features
* **Output Stationary Logic:** Minimizes partial sum movement by keeping accumulation results local to the Processing Element until calculation is complete.
* **Parameterized Design:**
    * `DIM`: Configurable array size (Default: 4x4).
    * `W`: Configurable data width (Default: 8-bit).
* **Signed Arithmetic:** Fully supports signed integer operations.
* **Internal Data Skewing:** The top-level module automatically handles the "skewing" of input data injection, ensuring correct timing without external pre-processing.
* **Latency:** The computation requires `3*DIM - 2` cycles to complete (10 cycles for a 4x4 array).

## Architecture

### 1. Processing Element (`Processing_Element.v`)
The fundamental building block of the array.
* **Function:** Performs Multiply-Accumulate (MAC) operations ($C_{out} = C_{in} + A \times B$).
* **Data Flow:**
    * Passes `Ain` to `Aout` (Horizontal propagation).
    * Passes `Bin` to `Bout` (Vertical propagation).
    * Accumulates the result in `Cout` internally.

### 2. Top-Level Controller (`Systolic_array_4x4.v`)
Orchestrates the data flow and grid management.
* **Grid Generation:** Uses `generate` blocks to instantiate a `DIM x DIM` grid of PEs.
* **Input Packing:** Accepts flattened 1D arrays for inputs and unpacks them into 2D registers for processing.
* **Valid Signal Propagation:** Manages the wave-front propagation of valid signals to activate PEs at the correct clock cycles.
* **Result Packing:** Once the cycle count reaches `TOTAL_CYCLE`, the results are packed back into a flattened 1D array for output.

## Parameters

| Parameter | Default | Description |
| :--- | :--- | :--- |
| `W` | 8 | Bit-width of the input elements (Output width is `2*W`). |
| `DIM` | 4 | The dimension of the square matrices ($N \times N$). |

## Signal Description

| Signal | Direction | Width | Description |
| :--- | :--- | :--- | :--- |
| `clk` | Input | 1 | System Clock. |
| `rst` | Input | 1 | Active High Reset. |
| `start` | Input | 1 | Signal to start the multiplication process. |
| `MatrixA` | Input | `DIM*DIM*W` | Flattened input matrix A (Row-major). |
| `MatrixB` | Input | `DIM*DIM*W` | Flattened input matrix B (Row-major). |
| `MatrixC` | Output | `2*DIM*DIM*W` | Flattened result matrix C. |
| `done` | Output | 1 | Asserted when multiplication is complete. |

## Usage

To simulate or integrate this module:

1.  Instantiate `Systolic_array_4x4` in your testbench or system.
2.  Apply `rst` (Active High).
3.  Load `MatrixA` and `MatrixB` with flattened data.
4.  Pulse the `start` signal.
5.  Wait for the `done` signal to go high.
6.  Read the result from `MatrixC`.

## File Structure

```text
├── Processing_Element.v    # Individual MAC unit
├── Systolic_array_4x4.v    # Top-level array and controller
└── README.md               # Project documentation
