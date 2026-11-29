# VIII. CONCLUSION

This paper presents a hybrid embedded software architecture for
integrating model-generated control logic with manually developed
component-based software in a real-time execution environment. The
architecture separates Basic Software, Model-Based Software, and
Application Software responsibilities while using an RTOS-managed
execution model and a controlled shared-data interface to coordinate
their interaction.

A FreeRTOS-based reference implementation demonstrates the architecture
using handwritten C components and MATLAB/Simulink-generated control
code. A wrapper provides the integration boundary between the generated
model lifecycle and the periodic RTOS execution context. Shared data are
organized into raw, processed, and command information, allowing the
software domains to exchange information without introducing direct
cross-layer dependencies.

An Ackermann-based electronic differential is used as the case study.
The case study demonstrates the complete path from model-based control
development to generated-code integration, periodic execution,
application processing, and functional evaluation. Runtime observations
and representative control scenarios support the feasibility of the
approach, while CUnit testing, static analysis, complexity analysis,
code coverage, requirements traceability, and CI automation provide
additional implementation evidence.

The results support the thesis that model-based and conventional
embedded development can be combined within a structured real-time
architecture rather than treated as independent development flows. The
principal value of the approach lies in the explicit separation of
generated algorithmic software from hardware-facing and
application-level responsibilities.

Future work should strengthen the evaluation through
Hardware-in-the-Loop and physical-system testing, quantitative timing
characterization, and systematic fault injection. In particular,
execution-time distributions, jitter, deadline behavior, and CPU
utilization should be measured under representative load conditions.
Sensor disconnection, communication delay, saturation, and timing-jitter
faults should also be evaluated and traced to corresponding verification
requirements. Finally, implementing the same architecture on additional
embedded platforms or RTOS environments would provide stronger evidence
regarding portability and generalizability.

## Thesis Basis

-   Chapter 6 --- Conclusions and Recommendations
-   Chapter 5 --- Findings and Discussion
