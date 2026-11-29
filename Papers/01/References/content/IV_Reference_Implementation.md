# IV. REFERENCE IMPLEMENTATION

## A. Implementation Environment

The proposed architecture was instantiated as a FreeRTOS-based embedded
application. The thesis implementation combines manually developed C
software with control code generated from a MATLAB/Simulink model. STM32
HAL services are used by the hardware-facing software, while FreeRTOS
provides task scheduling, software timers, semaphores, mutexes, and
other runtime mechanisms.

The implementation follows static-allocation principles for RTOS objects
where specified in the thesis requirements. Tasks, synchronization
objects, and scheduler-related structures are created during system
initialization so that the execution environment is established before
normal periodic operation begins.

The experimental setup includes a steering and pedal mechanism used to
provide representative control inputs. Runtime behavior is observed
using SEGGER SystemView, while the software verification environment
uses CUnit and automated analysis tools.

### Planned Figure

**Experimental Setup** should preferably be placed in Section VI-A
rather than duplicated here.

## B. Component-Based Software Implementation

The handwritten software follows a component-oriented C structure.
Components expose initialization and runnable operations while
encapsulating their internal state and implementation details.
Object-oriented patterns are emulated where useful through C structures
and controlled interfaces. Singleton-style construction is used for
components that must exist as a single system instance.

The software lifecycle includes ordered initialization stages managed at
system level. The thesis requirements specify that core components are
initialized before periodic operation and that invalid initialization or
state conditions should lead to controlled behavior.

The BSW domain contains hardware-facing components. In the reference
implementation these components use STM32 HAL services for activities
such as ADC acquisition and other low-level interfaces. The ASW domain
contains application-processing components, including steering-angle,
gas, and brake processing. These components operate on shared data and
apply application-level logic rather than directly accessing hardware.

The component organization is important to the paper because it provides
the handwritten side of the hybrid architecture. The contribution is not
the use of C components in isolation, but their explicit integration
boundary with generated software.

## C. Model-Based Software Integration

The control model is implemented in MATLAB/Simulink and converted into C
source code using Embedded Coder. The generated software exposes model
lifecycle operations such as initialization and periodic step execution.

A wrapper layer connects this generated interface to the RTOS-managed
component architecture. On the first invocation, the wrapper initializes
the generated model. During subsequent invocations, it transfers
application inputs into the generated model input structure, invokes the
model step when required, and copies generated outputs to the
surrounding software interface.

The wrapper also resolves a potential difference between the RTOS
invocation period and the model sample period. A counter determines
whether the generated `step()` function should execute on a given MBSW
activation. If no model step is due, the wrapper preserves and returns
the last valid output. This creates a controlled rate-adaptation
boundary without embedding RTOS scheduling logic inside the generated
model.

The integration flow can therefore be represented as:

`MATLAB/Simulink → Generated C → Wrapper → MBSW Component/Runner → RTOS`

### Planned Figure

**Model-Generated Code Integration Flow**

The existing thesis source-code screenshots should not be the main
explanatory figure. They can be replaced by a compact flow diagram,
while a short code listing may be retained only if required to
demonstrate the wrapper mechanism.

## D. RTOS-Based Scheduling and Synchronization

The FreeRTOS reference implementation contains BSW, MBSW, and ASW
threads. The timer service/daemon provides the common timing basis.
Binary semaphores are used to release the periodic tasks according to
their configured rates.

The thesis specifies the following implementation-oriented schedule:

-   BSW: approximately 1 ms, highest relative priority;
-   MBSW: approximately 5 ms, medium relative priority;
-   ASW: approximately 10 ms, lower relative priority.

The tasks exchange information through the SharedSignalStore. Mutex
protection is used for shared-data updates, while snapshot reads provide
a consistent copy to consumers. This organization reduces direct
dependencies among tasks and provides a defined synchronization boundary
between the generated and handwritten software.

SystemView observations in the thesis show periodic activity associated
with the timer service and the software threads. These observations are
used later as runtime evidence rather than as a claim of formal
schedulability analysis.

### Planned Figure

**RTOS-Based Scheduling and Synchronization of the Reference
Implementation**

Use the redesigned thesis scheduling figure with English terminology and
readable IEEE-scale labels.

## Thesis Basis

-   Sections 3.3.4 and 3.4
-   Section 4.2 --- Mathematical Model Integration into the Real-Time
    System
-   Thesis Figs. 4.2, 4.3, and 4.4
-   High-level and component-level requirements in the appendices
