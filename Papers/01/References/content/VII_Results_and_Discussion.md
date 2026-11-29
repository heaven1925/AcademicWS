# VII. RESULTS AND DISCUSSION

## A. Architectural Integration

The implementation demonstrates that model-generated control software
can be incorporated into a manually developed component-based embedded
application without placing hardware or RTOS dependencies inside the
generated control model. The wrapper establishes a controlled execution
boundary, while the SharedSignalStore provides a defined data boundary.

This is the principal result with respect to the research question. The
integration is systematic because the model has a defined lifecycle,
invocation mechanism, input/output interface, execution context, and
data-exchange path. Similarly, the handwritten components have explicit
roles within BSW and ASW rather than forming an unstructured collection
of platform code around the generated model.

The architecture also allows the model-generated software to remain
replaceable at the interface level. A regenerated model can preserve the
surrounding execution architecture provided that its interface and
timing assumptions remain compatible.

## B. Real-Time Behavior

The FreeRTOS implementation separates hardware-facing, model, and
application processing into periodic execution units with different
periods and priorities. The timer-service and semaphore mechanism
provides a common timing basis, while SystemView observations show the
expected grouped task activity.

The thesis results indicate that the implemented scheduling arrangement
supports the required functional execution of the electronic
differential scenarios. However, the current evidence should not be
overstated. A stronger real-time evaluation would require explicit
measurements of worst-case execution time, activation jitter, response
time, CPU utilization, and deadline misses over sufficiently long
observation intervals.

Accordingly, the paper can claim that the reference implementation
exhibits the intended periodic real-time execution behavior under the
evaluated configuration. It should not claim a formal guarantee beyond
the evidence available.

## C. Modularity and Separation of Concerns

The architecture separates three types of change.

First, changes to low-level hardware interaction are localized primarily
to BSW. Second, changes to the mathematical control model are localized
to MBSW and its wrapper/interface. Third, application-level rules and
command processing remain within ASW.

The SharedSignalStore further reduces direct dependencies by giving each
software domain a defined data ownership role. BSW publishes raw data,
MBSW publishes processed/model data, and ASW publishes command data.
Snapshot-oriented reads provide consumers with a consistent view without
requiring direct knowledge of the producer implementation.

This separation is significant for model-based embedded development
because automatic code generation alone does not guarantee a modular
system architecture. The surrounding runtime and interface design
determine whether generated software remains isolated from
platform-specific concerns.

The verification workflow also supports modularity. Component-level
requirements and tests provide evidence at a smaller granularity than
system-level functional scenarios, while CI automation helps reproduce
the analysis and test process.

## D. Limitations and Generalizability

The study has several limitations that should be explicitly stated.

**Single case study.** The architecture is demonstrated using one
electronic-differential control application. This supports feasibility
but does not establish general effectiveness across all real-time
embedded domains.

**Limited quantitative timing evidence.** The thesis provides SystemView
observations and configured task periods, but a publication-strength
timing characterization would benefit from measured execution-time
distributions, jitter, response times, CPU load, and deadline-miss
statistics.

**No full HIL/vehicle validation.** The thesis recommends extending the
work to Hardware-in-the-Loop or real-hardware experiments in which
timestamped telemetry can be compared against expected model behavior.

**Limited fault-injection evidence.** Future evaluation should include
systematic sensor disconnection, delay, saturation, and jitter cases and
link negative scenarios to verification requirements.

**AUTOSAR-inspired rather than AUTOSAR-conformant.** The architecture
adopts concepts comparable to layered automotive software development,
but the paper should not imply formal AUTOSAR compliance.

**Portability remains to be demonstrated across platforms.** The
architectural separation suggests that the approach can support
portability, but this should be validated by migrating the same model
and component interfaces to another RTOS or microcontroller platform.

These limitations also define the most useful next experiments.
Repeating the same functional scenarios under HIL conditions, collecting
timing distributions, and applying fault injection would convert the
current feasibility evidence into a stronger evaluation of robustness
and portability.

## Direct Answer to the Research Question

Based on the implemented case study, **yes, model-generated control
logic and manually developed component-based embedded software can be
systematically integrated within a real-time software architecture**,
provided that the integration explicitly defines:

1.  software-layer responsibilities;
2.  model lifecycle and wrapper behavior;
3.  RTOS execution and synchronization rules;
4.  shared-data ownership and consistency mechanisms; and
5.  verification links from requirements to implementation evidence.

This conclusion is bounded by the evaluated FreeRTOS/STM32
electronic-differential implementation and should not be generalized
beyond the available evidence without additional case studies.

## Thesis Basis

-   Chapter 5 --- Findings and Discussion
-   Chapter 6 --- Conclusions and Recommendations
-   Section 3.4
-   Sections 4.5--4.6
