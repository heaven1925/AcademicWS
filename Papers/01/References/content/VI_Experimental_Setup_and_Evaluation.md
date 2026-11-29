# VI. EXPERIMENTAL SETUP AND EVALUATION

The evaluation is organized around three questions: whether the
architecture executes in the intended real-time organization, whether
the electronic differential behaves correctly under representative
functional scenarios, and whether the implementation is supported by
systematic software-verification evidence.

## A. Experimental Setup

The thesis uses a physical steering and pedal assembly as an input setup
for the embedded implementation. The mechanism provides representative
steering, throttle, and brake inputs for the control application. The
embedded target executes the FreeRTOS-based software architecture, while
runtime behavior can be observed using SEGGER SystemView.

The experimental environment combines:

-   an STM32-based embedded target;
-   FreeRTOS;
-   manually developed BSW and ASW C components;
-   MATLAB/Simulink-generated electronic-differential code;
-   the model wrapper and MBSW runner;
-   SharedSignalStore-based data exchange;
-   steering/pedal input hardware; and
-   runtime/software verification tooling.

### Planned Figure

**Fig. X. Experimental Setup Used for the Electronic Differential Case
Study**

Use the annotated steering/pedal photograph.

## B. Real-Time Execution Evaluation

The runtime architecture is evaluated using SystemView observations of
task execution and CPU activity. The thesis reports a periodic pattern
in which timer-service activity is followed by execution bursts
associated with the MBSW, BSW, and ASW software threads. The observed
behavior is consistent with the intended semaphore-based periodic
release mechanism and the configured task organization.

The evidence should be presented conservatively. The SystemView trace
demonstrates the observed execution organization of the implemented
configuration, but the thesis does not provide a complete formal
schedulability proof. Therefore, terms such as *deterministic
organization*, *periodic execution behavior*, or *observed real-time
execution* are preferable to unsupported claims of universally
guaranteed timing.

### Planned Figure

**Runtime Task Execution Observed Using SEGGER SystemView**

The redesigned figure should retain the task timeline and CPU-load view
while improving label readability.

### Recommended Quantitative Table

If raw timing measurements can be recovered, add:

  ----------------------------------------------------------------------------
  Task         Period Priority          Avg.        Max.     Jitter   Deadline
                                   Execution   Execution                Misses
                                        Time        Time            
  -------- ---------- ---------- ----------- ----------- ---------- ----------
  BSW            1 ms High               TBD         TBD        TBD        TBD

  MBSW           5 ms Medium             TBD         TBD        TBD        TBD

  ASW           10 ms Lower              TBD         TBD        TBD        TBD
  ----------------------------------------------------------------------------

**Do not populate TBD values from estimation.** They should be measured
or extracted from retained runtime data.

## C. Functional Scenario Evaluation

The thesis evaluates the electronic differential under a broad set of
simulation/functional scenarios. These include speed changes, steering
sweeps, simultaneous throttle and steering changes, braking behavior,
parking, lane-change behavior, stop-and-go operation, avoidance
maneuvers, roundabout/island entry and exit, and downhill operation.

For a conference paper, only a representative subset should be retained.
A compact four-panel figure is recommended.

### Scenario 1 --- Multi-Frequency Steering Sweep

This scenario varies steering behavior across different frequencies
while monitoring the inner- and outer-wheel speed references. It is
useful for demonstrating that the differential response changes
consistently with steering input and that the two wheel references
diverge as required during turning.

### Scenario 2 --- Simultaneous Throttle and Steering Ramp

This scenario changes longitudinal and steering-related inputs together.
It provides stronger evidence than an isolated steering test because the
model must process combined input variation while maintaining
differentiated wheel-speed references.

### Scenario 3 --- Emergency Braking

The emergency-braking scenario introduces braking behavior into the
application flow. It is useful for demonstrating the interaction between
the control model and application-level processing rather than
evaluating the Ackermann model alone.

### Scenario 4 --- Complex Maneuver

Either the double-lane-avoidance scenario or the roundabout/island
entry--exit scenario can be selected. The objective is to show the
integrated behavior under a more dynamic sequence than a simple step or
ramp.

### Planned Figure

**Representative Functional Scenarios:**\
(a) multi-frequency steering sweep,\
(b) simultaneous throttle--steering ramp,\
(c) emergency braking, and\
(d) double-lane avoidance or roundabout entry/exit.

The final paper should explain what each trace demonstrates. The figures
should not be presented only as screenshots.

## D. Verification Evidence

The thesis includes a requirements-driven software verification
workflow. Component requirements are linked to unit-test requirements
and corresponding tests. CUnit is used for unit testing, while external
hardware dependencies can be replaced with stubs to obtain repeatable
component-level tests.

The unit-test structure follows defined test suites and test cases.
Numerical comparisons use explicit tolerances where required. The thesis
also describes a traceability chain from requirements to test artifacts
and coverage evidence.

The automated quality workflow includes:

-   CUnit unit tests;
-   Cppcheck static analysis;
-   Lizard complexity analysis;
-   gcovr coverage reporting;
-   GitLab CI pipeline execution;
-   quality-gate behavior; and
-   publication of generated reports.

The CI pipeline is valuable supporting evidence but should remain
secondary in this architecture paper. Detailed CI methodology can be
reserved for a separate verification-focused publication.

### Planned Verification Figure

A compact flow should replace multiple UI screenshots:

`Requirement → Component Requirement → Implementation → Unit Test → CUnit → Coverage/Static Analysis → CI Quality Gate`

### Optional Supporting Evidence

A small CUnit result or CI pipeline image may be included if page space
permits, but logos and large development-tool screenshots should be
avoided.

## Thesis Basis

-   Sections 4.1--4.6
-   Thesis Fig. 3.13
-   Thesis Figs. 4.1, 4.4--4.25
-   Thesis Figs. 4.31--4.39
-   Requirement and test appendices
