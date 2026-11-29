# Abstract

Real-time embedded control systems increasingly combine automatically
generated control software with manually developed software components
responsible for hardware abstraction, application logic, safety-related
processing, and operating-system integration. However, integrating these
development styles within a common real-time execution environment
introduces architectural challenges related to separation of concerns,
deterministic scheduling, data exchange, and verification. This paper
presents a hybrid embedded software architecture that integrates
model-generated control logic and component-based handwritten C software
within a real-time operating system. The architecture separates basic
software, model-based software, and application software into
independently scheduled execution units and uses a shared signal store
to provide controlled data exchange between these units. A
FreeRTOS-based reference implementation is developed in which basic
software, a model runner, and application software execute periodically
with different timing requirements. An Ackermann-geometry-based
electronic differential is used as a case study to demonstrate the
integration of MATLAB/Simulink-generated control code with the
component-based runtime architecture. The implementation is evaluated
through real-time execution observations, functional driving scenarios,
unit testing, static analysis, complexity analysis, code coverage, and
continuous-integration evidence. The thesis results indicate that the
proposed organization enables model-generated and manually developed
software to coexist within a deterministic and traceable embedded
workflow while preserving functional separation between hardware
interaction, control-model execution, and application-level processing.

> **Draft note:** Before submission, quantitative timing values should
> be added to the abstract only if they can be supported by measured
> data. The current thesis primarily provides qualitative SystemView
> evidence and functional scenario results.

# Index Terms

Embedded software, model-based development, component-based software,
real-time operating systems, FreeRTOS, electronic differential,
Ackermann steering geometry, software architecture, continuous
integration.

# Thesis Basis

-   Thesis Abstract
-   Section 1.3.1 --- Original Contribution
-   Section 3.4 --- Layered Integration of Model-Based and Conventional
    Coding
-   Section 4 --- Experimental Studies
-   Section 5 --- Findings and Discussion
-   Section 6 --- Conclusions and Recommendations
