# AMBA APB Design and Verification Using UVM

## Project Overview

I worked on this project to understand how the AMBA Advanced
Peripheral Bus (APB) protocol operates and how a digital
design can be verified using SystemVerilog and Universal
Verification Methodology (UVM).

The project covers APB read and write transactions,
testbench development, transaction generation, protocol
monitoring and scoreboard-based verification.

Through this project, I gained practical experience in
building a modular verification environment and analysing
simulation results using QuestaSim.

## Project Details

| Parameter | Description |
| --- | --- |
| Protocol | AMBA APB |
| Design Language | SystemVerilog |
| Verification Language | SystemVerilog |
| Verification Methodology | UVM |
| Simulation Tool | QuestaSim |
| Address Width | 8-bit |
| Data Width | 8-bit |
| Domain | VLSI Design Verification |

## Project Objectives

- Understand the AMBA APB protocol and its operation.
- Design an APB slave interface.
- Develop a reusable UVM verification environment.
- Generate randomized read and write transactions.
- Monitor APB signal behaviour.
- Compare expected and actual results using a scoreboard.
- Implement assertions and functional coverage.
- Analyse simulation results and debug verification issues.

## APB Protocol

The Advanced Peripheral Bus (APB) is part of the AMBA
protocol family. It is commonly used for communication
with low-bandwidth peripherals such as UART, GPIO,
timers and other control registers.

### APB Signals

| Signal | Description |
| --- | --- |
| PCLK | Clock signal |
| PRESETn | Active-low reset |
| PADDR | Address bus |
| PSEL | Peripheral selection |
| PENABLE | Enables the access phase |
| PWRITE | Selects read or write operation |
| PWDATA | Write data |
| PRDATA | Read data |
| PREADY | Indicates transfer readiness |

### APB Operating States

- IDLE – No transfer is in progress.
- SETUP – Address, control and write data are provided.
- ACCESS – PENABLE is asserted and the transfer completes
  when PREADY is HIGH.

## UVM Verification Architecture

The verification environment consists of the following
components.

| Component | Responsibility |
| --- | --- |
| Sequence Item | Defines transaction properties |
| Sequence | Generates transaction scenarios |
| Sequencer | Manages transaction requests |
| Driver | Converts transactions into signal-level activity |
| Interface | Connects the testbench and DUT |
| Monitor | Observes bus transactions |
| Agent | Groups related verification components |
| Scoreboard | Compares expected and actual results |
| Coverage | Tracks exercised verification scenarios |
| Assertions | Checks specified protocol properties |
| Environment | Integrates verification components |
| Test | Controls test execution |
| Top Module | Instantiates the DUT and interface |

## Source Code

The following files are arranged in a logical reading order.

| S.No. | Source File | Description |
| --- | --- | --- |
| 01 | [APB_DESIGN.sv](Source-Code/APB_DESIGN.sv) | RTL Design |
| 02 | [APB_IF.sv](Source-Code/APB_IF.sv) | Interface |
| 03 | [APB_DUT.sv](Source-Code/APB_DUT.sv) | DUT Wrapper |
| 04 | [APB_SEQ_ITEM.sv](Source-Code/APB_SEQ_ITEM.sv) | Sequence Item |
| 05 | [APB_SEQ.sv](Source-Code/APB_SEQ.sv) | Sequence |
| 06 | [APB_SEQR.sv](Source-Code/APB_SEQR.sv) | Sequencer |
| 07 | [APB_DRV.sv](Source-Code/APB_DRV.sv) | Driver |
| 08 | [APB_MON1.sv](Source-Code/APB_MON1.sv) | Monitor 1 |
| 09 | [APB_MON2.sv](Source-Code/APB_MON2.sv) | Monitor 2 |
| 10 | [APB_AGENT1.sv](Source-Code/APB_AGENT1.sv) | Agent 1 |
| 11 | [APB_AGENT2.sv](Source-Code/APB_AGENT2.sv) | Agent 2 |
| 12 | [APB_SB.sv](Source-Code/APB_SB.sv) | Scoreboard |
| 13 | [APB_COVERAGE.sv](Source-Code/APB_COVERAGE.sv) | Functional Coverage |
| 14 | [APB_ASSERTION.sv](Source-Code/APB_ASSERTION.sv) | Assertions |
| 15 | [APB_ENV.sv](Source-Code/APB_ENV.sv) | Environment |
| 16 | [APB_TEST.sv](Source-Code/APB_TEST.sv) | Test |
| 17 | [APB_TEST1.sv](Source-Code/APB_TEST1.sv) | Additional Test |
| 18 | [APB_TOP.sv](Source-Code/APB_TOP.sv) | Top Module |
| 19 | [run.do](Source-Code/run.do) | Simulation Script |

## Verification Methodology

### Randomized Testing

SystemVerilog randomization is used to generate different
address and data combinations for APB transactions.

### Scoreboard-Based Verification

The scoreboard compares the expected results with the
observed DUT behaviour and reports matches or mismatches.

### Functional Coverage

Functional coverage helps determine which transaction
scenarios have been exercised during simulation.

### SystemVerilog Assertions

Assertions help identify violations of specified timing
and protocol requirements during simulation.

## Simulation Results

The following results were recorded during a QuestaSim
simulation of the APB verification environment.

| Verification Metric | Recorded Result |
| --- | --- |
| UVM_INFO | 57 |
| UVM_WARNING | 0 |
| UVM_ERROR | 0 |
| UVM_FATAL | 0 |
| Scoreboard Matches | 10 |
| Simulation End Time | 320 ns |

The recorded simulation completed with 10 scoreboard
matches and no reported UVM errors or fatal errors.

[View Simulation Results](Simulation-Results/)

## How to Run the Simulation

1. Download or clone this repository.
2. Open QuestaSim with UVM support.
3. Change the working directory to Source-Code.
4. Execute the simulation script using the Transcript window.

    do run.do

5. Review the simulation transcript and scoreboard results.

## Project Documentation

| Document | Link |
| --- | --- |
| Source Code | [View Files](Source-Code/) |
| Internship Report and Presentation | [View Documents](Documentation/) |
| Simulation Results | [View Results](Simulation-Results/) |
| Internship Certificate | [View Certificate](Certificate/) |

## Technical Skills

- Verilog HDL
- SystemVerilog
- Universal Verification Methodology (UVM)
- AMBA APB Protocol
- Object-Oriented Programming
- Constrained Randomization
- Functional Coverage
- SystemVerilog Assertions
- Scoreboard-Based Verification
- Waveform Analysis
- Simulation and Debugging
- QuestaSim

## What I Learned

Through this project, I developed a better understanding
of how verification components interact within a UVM
environment.

I learned how transactions are generated, driven to the
DUT, monitored and checked using a scoreboard. I also
gained experience in analysing protocol timing,
understanding simulation logs and debugging verification
issues.

## Future Improvements

- Expand directed and constrained-random test scenarios.
- Verify different wait-state conditions.
- Extend protocol assertion checks.
- Improve functional coverage.
- Automate regression testing.
- Extend verification to AXI and AHB protocols.

## Author

**Allumolu Thulasi Krishna**

M.Tech – VLSI and Embedded Systems

Jawaharlal Nehru Technological University Kakinada

Interested in VLSI Front-End Design Verification.

[GitHub Profile](https://github.com/Krishna1926)
