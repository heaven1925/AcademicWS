# II. RELATED WORK

> **Important:** This section is intentionally a thesis-grounded draft.
> The final IEEE paper requires a new and current literature search. The
> thesis literature review can establish the conceptual basis, but the
> novelty/gap claim should not rely only on the thesis references.

## A. Model-Based Development in Embedded Systems

Model-Based Development (MBD) uses executable models to describe system
behavior and control algorithms before final embedded implementation. In
the thesis, MATLAB/Simulink is used to represent the mathematical
electronic-differential behavior and Embedded Coder is used to produce C
source code for integration into the embedded software. This workflow
separates mathematical/control development from low-level hardware
implementation and enables the model to be evaluated before and during
software integration.

For real-time embedded control, the generated code cannot be considered
independently from its execution context. Sampling periods, input and
output interfaces, initialization behavior, invocation rate, numerical
types, and data consistency affect the behavior of the integrated
system. Consequently, the relevant problem for this paper is not merely
model-to-code transformation, but the architectural integration of
generated code into an RTOS-managed software system.

The thesis also adopts a V-Model-oriented development process in which
requirements, design, implementation, and verification are connected.
This is relevant because the model is treated as one software element in
a broader lifecycle rather than as the complete embedded application.

**Final-paper literature task:** Add recent references on model-based
software development, automatic code generation, Simulink/Embedded Coder
integration, and real-time embedded control.

## B. Component-Based Embedded Software Architectures

Component-based development decomposes embedded software into software
units with defined responsibilities and interfaces. The thesis
implements component-oriented patterns in C, including component
initialization, runnable operations, controlled state, singleton-style
access where required, and explicit interaction through software
interfaces.

This decomposition is used to isolate three major concerns. Basic
software handles hardware-facing operations. Model-based software
executes the generated control model. Application software implements
application-level rules and processing. Rather than allowing arbitrary
dependencies among these elements, the architecture introduces a shared
data abstraction through which the components exchange raw, processed,
and command data.

This organization is particularly relevant to embedded systems because
hardware-specific operations and algorithmic software evolve for
different reasons. A component boundary allows model-generated logic to
be replaced or regenerated without requiring the control model itself to
implement ADC, PWM, CAN, RTOS, or other platform-specific services.

**Final-paper literature task:** Add sources on component-based embedded
software, layered automotive software architecture, interface-based
design, separation of concerns, and portable embedded C architectures.

## C. Hybrid Development Approaches for Real-Time Systems

The thesis identifies the combined use of model-based and conventional
embedded software development as its principal methodological
contribution. Many embedded projects employ both generated and
handwritten software in practice, but the research issue considered here
is how these two software origins are systematically integrated into a
common architecture and execution model.

The proposed hybrid approach assigns model-generated and manually
developed software to explicit architectural roles. Generated control
logic executes within the MBSW domain, hardware-facing software remains
within BSW, and higher-level application processing is placed in ASW. A
shared signal store provides a controlled communication boundary.
FreeRTOS provides the scheduling and synchronization mechanisms needed
to execute these software domains periodically.

The distinction from a purely model-based application is therefore
architectural: the model is not expected to own the entire software
stack. Similarly, the approach differs from a purely handwritten
embedded application because the control algorithm is generated from an
executable model and integrated as a managed software element.

The literature gap must be formulated carefully in the final paper. The
thesis supports the claim that the work demonstrates an integrated
hybrid implementation, but it does not by itself establish that
equivalent approaches are absent from the broader literature. A
publication-quality gap statement should therefore be based on an
updated review comparing:

-   model-centric embedded development;
-   component-based and layered embedded architectures;
-   generated-code integration patterns;
-   RTOS-based execution of generated control models; and
-   approaches that combine these elements with traceable verification.

A defensible gap statement should identify the specific combination or
integration mechanism that is insufficiently addressed rather than
claiming that hybrid model-based/handwritten development has not
previously been studied.

## Related-Work Positioning for the Paper

The intended positioning is:

**Existing approaches**\
Model-Based Development + Component-Based Development + RTOS execution

**Paper focus**\
A defined architectural boundary and runtime integration mechanism for
combining model-generated control logic with manually developed embedded
software components.

**Demonstration**\
FreeRTOS + handwritten C components + Simulink-generated C.

**Case study**\
Ackermann-based electronic differential.

## Thesis Basis

-   Chapter 2 --- Literature Review
-   Section 3.3 --- V-Model-Oriented Software Development
-   Section 3.3.1 --- Component-Based Development
-   Section 3.4 --- Layered Integration
-   Section 1.3.1 --- Original Contribution
