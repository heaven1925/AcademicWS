# I. INTRODUCTION

Software-intensive embedded control systems commonly contain software
artifacts produced using different development paradigms. Control
algorithms may be designed and validated in a model-based development
environment and subsequently transformed into executable C code, whereas
hardware abstraction, operating-system integration, data management,
diagnostic functions, and application-level rules are frequently
implemented manually. Combining these artifacts in a real-time embedded
system requires more than code generation alone. The generated control
logic must be integrated into a software architecture with explicit
execution semantics, interfaces, synchronization mechanisms, and
verification activities.

Model-Based Development (MBD) provides an effective means of
representing mathematical behavior, rapidly evaluating control
algorithms, and generating implementation code from an executable model.
Conventional embedded C development, on the other hand, provides direct
control over hardware interaction, memory use, interfaces, and runtime
behavior. These two approaches are therefore complementary. The
architectural problem addressed in this work is how model-generated
control logic and manually developed component-based software can
coexist systematically within the same real-time execution environment
without tightly coupling the model to hardware-specific or
operating-system-specific implementation details.

The work presented in the thesis addresses this problem through a
layered architecture implemented on FreeRTOS. The software is organized
into Basic Software (BSW), Model-Based Software (MBSW), and Application
Software (ASW) execution domains. The BSW layer performs low-level
hardware-related activities, the MBSW layer periodically executes
model-generated control software, and the ASW layer applies
application-level processing and control rules. Data exchange between
these domains is mediated through a shared signal store rather than
direct cross-layer access. The resulting organization is intended to
preserve separation of concerns while providing deterministic periodic
execution.

The development process was structured using a V-Model-oriented
lifecycle. Requirements definition, detailed design, implementation,
unit testing, integration, and verification were treated as related
engineering activities rather than isolated implementation steps. The
architecture also adopts component-oriented C implementation practices,
including explicit component interfaces, initialization and runnable
functions, and controlled shared-data access. The model-based portion is
generated from a MATLAB/Simulink representation of an Ackermann-based
electronic differential and is connected to the runtime through a
wrapper layer.

An electronic differential for an electric vehicle is used as the
reference case study. Ackermann steering geometry determines the
relationship between steering angle and the required inner- and
outer-wheel velocity references during a turn. The mathematical model
itself is not presented as a new steering algorithm. Instead, it
provides a representative real-time control workload through which the
proposed integration architecture can be implemented and evaluated.

The central research question of the paper is:

> **Can model-generated control logic and manually developed
> component-based embedded software be systematically integrated within
> a real-time software architecture?**

To investigate this question, the paper separates the proposed
architecture from its specific case-study implementation. First, a
generic hybrid embedded software architecture is defined. Second, a
FreeRTOS-based reference implementation demonstrates how handwritten C
components and model-generated C code are connected. Third, the
electronic differential application maps the generic architecture to a
concrete control problem. Finally, the implementation is evaluated using
runtime observations, representative functional scenarios, and software
verification evidence.

The main contributions of this paper are therefore:

1.  a layered hybrid embedded software architecture separating
    model-generated software, manually developed basic software, and
    application software;
2.  a controlled data-exchange mechanism based on a shared signal store
    and snapshot-oriented access;
3.  an RTOS execution model that coordinates software domains with
    periodic scheduling and synchronization;
4.  a reference implementation demonstrating the integration of
    generated control code through a wrapper into a component-based
    FreeRTOS application; and
5.  a case-study evaluation combining real-time execution evidence,
    functional scenarios, and requirements-driven verification
    artifacts.

The remainder of the paper is organized as follows. Section II discusses
the model-based, component-based, and hybrid development background
relevant to the proposed approach. Section III presents the generic
architecture. Section IV describes its reference implementation. Section
V introduces the electronic differential case study. Section VI presents
the experimental setup and evaluation. Section VII discusses the
results, architectural implications, and limitations. Section VIII
concludes the paper and identifies directions for further validation.

## Drafting Notes

-   Do not claim that Ackermann steering geometry is novel.
-   Do not claim AUTOSAR compliance. The thesis describes an
    AUTOSAR-inspired methodology.
-   The paper's primary contribution should remain the **integration
    architecture**, not the electronic differential algorithm.
-   Add current external literature citations to the motivation and gap
    statements before submission.

## Thesis Basis

-   Sections 1.1--1.3
-   Section 1.3.1 --- Original Contribution
-   Sections 3.3--3.4
-   Thesis Abstract and Conclusions
