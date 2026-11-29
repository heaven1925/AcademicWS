# III. PROPOSED HYBRID EMBEDDED SOFTWARE ARCHITECTURE

This section defines the architecture independently from the electronic
differential case study. The objective is to describe the reusable
architectural concepts before introducing the concrete FreeRTOS and
Ackermann implementation.

## A. Architectural Design Principles

The proposed architecture is based on five design principles.

**Separation of software origins and responsibilities.** Model-generated
control software and manually developed embedded software are treated as
distinct software domains. Generated algorithms are not required to
contain hardware-access or operating-system logic.

**Layered decomposition.** Hardware-facing services, model execution,
and application-level processing are separated into Basic Software
(BSW), Model-Based Software (MBSW), and Application Software (ASW).

**Explicit interfaces.** Interaction among domains occurs through
defined data interfaces rather than uncontrolled global dependencies.

**Deterministic execution.** Software domains execute periodically under
RTOS control. Timing and priority are assigned according to the role and
latency sensitivity of each domain.

**Controlled shared data.** Shared data are organized according to
ownership and processing level. Synchronization protects consistency
while keeping critical sections short.

These principles allow the control model to remain focused on
algorithmic behavior while the handwritten software handles
platform-specific and application-specific concerns.

## B. Layered Software Architecture

The generic architecture contains the following logical layers:

1.  **Application Software (ASW):** application-level rules, validation,
    safety-oriented constraints, command conditioning, and final command
    generation.
2.  **Model-Based Software (MBSW):** generated algorithmic/control code
    executed through a model runner or wrapper.
3.  **Basic Software (BSW):** hardware abstraction and low-level I/O
    activities such as acquisition and actuator/interface updates.
4.  **Shared Data and Interfaces:** a controlled communication mechanism
    between software domains.
5.  **RTOS:** scheduling, task activation, synchronization, and runtime
    services.
6.  **Hardware:** the target embedded platform and physical interfaces.

The central architectural decision is that model-generated code is
embedded as one controlled layer of the system rather than being allowed
to directly manage hardware or RTOS services.

### Planned Figure

**Fig. 1. Proposed Hybrid Embedded Software Architecture**

The paper version should be a generic redraw of thesis Fig. 3.12.
Case-study-specific names such as Ackermann, steering, gas, or STM32
should be omitted from the generic architecture figure.

## C. Component Interaction and Data Exchange

The thesis implements data exchange through a `SharedSignalStore`. The
store contains a consistent snapshot divided conceptually into three
data groups:

-   **raw:** hardware-originated data written by BSW;
-   **processed:** model-derived values written by MBSW; and
-   **command:** application-level command values written by ASW.

The producer responsibilities are therefore explicit. BSW owns the
update of raw data, MBSW owns processed model outputs, and ASW owns
command data. Consumers obtain a consistent snapshot through a
controlled read operation rather than accessing partially updated data.

Writes are performed within short mutex-protected critical sections.
Snapshot-oriented reads reduce the duration for which shared resources
must remain locked. Where ordered event transfer is required, RTOS queue
mechanisms can complement the shared-memory mechanism.

This approach creates loose coupling among software domains. A component
depends on the shared interface contract rather than the internal
implementation of another thread. The architecture consequently
separates data production from data consumption and limits cross-layer
dependencies.

### Planned Figure

**Fig. 2 or supporting subfigure. Component Interaction and Shared Data
Exchange**

Recommended logical representation:

`BSW → raw → SharedSignalStore → MBSW → processed → SharedSignalStore → ASW → command`

The actual diagram should show the SharedSignalStore as one central
component rather than implying that multiple physical stores exist.

## D. Real-Time Execution Model

The runtime architecture uses periodic RTOS execution units. In the
thesis implementation, timing is organized around a FreeRTOS software
timer. The timer service/daemon periodically advances a common counter
and releases binary semaphores according to configured division ratios.
The software tasks wait in a blocked state, execute when released, and
then return to the blocked state.

The execution roles have different timing sensitivities. The BSW thread
is associated with short-period hardware interaction and is assigned the
highest priority. The MBSW thread periodically executes the generated
control model. The ASW thread runs at a longer period and performs
application-level processing. This priority organization is intended to
prevent higher-level application processing from disturbing
time-sensitive hardware activities.

The thesis implementation uses nominal periods of:

  --------------------------------------------------------------------------
  Execution Domain        Nominal Period Relative         Main
                                         Priority         Responsibility
  ---------------- --------------------- ---------------- ------------------
  BSW                               1 ms High             Hardware-related
                                                          processing

  MBSW / Model                      5 ms Medium           Generated model
  Runner                                                  execution

  ASW                              10 ms Lower            Application rules
                                                          and command
                                                          processing
  --------------------------------------------------------------------------

The generic architecture does not require these exact periods. They are
reference-implementation parameters and should therefore be presented in
Section IV rather than as universal properties of the proposed
architecture.

### Planned Figure

A generic execution diagram should show:

`RTOS Timer/Daemon → task release → BSW / MBSW / ASW → synchronized shared-data exchange`

## Thesis Basis

-   Section 3.4
-   Section 3.4.1 --- Threads
-   Section 3.4.2 --- Scheduling and Priorities
-   Section 3.4.3 --- Data Sharing and Synchronization
-   Thesis Figs. 3.12 and 3.13
