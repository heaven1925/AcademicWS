# V. CASE STUDY: ELECTRONIC DIFFERENTIAL CONTROL

## A. Electronic Differential Control Model

An electronic differential is used as the control case study for the
proposed architecture. During a vehicle turn, the inner and outer wheels
follow paths with different radii and therefore require different
wheel-speed references. The thesis models this relationship using
Ackermann steering geometry.

The relevant geometric quantities include the wheelbase, track width,
turning radius, and steering angle. The steering input is used to
determine the turning geometry, from which the required inner- and
outer-wheel speed references are derived.

The Ackermann relationship is an established kinematic model and is not
claimed as an algorithmic contribution of this paper. Its role is to
provide a compact but meaningful real-time control function with
continuous inputs, mathematical processing, and multiple outputs.

### Planned Figure

**Ackermann-Based Electronic Differential Model Used in the Case Study**

Redraw thesis Fig. 3.1 with consistent mathematical notation and
IEEE-readable labels.

## B. Model-Based Control Implementation

The electronic differential equations are represented in
MATLAB/Simulink. Steering angle and throttle-related information are
supplied to the model, and the model produces inner- and outer-wheel
speed references.

Embedded Coder is used to generate C code from the model. The generated
implementation includes a periodic step function that evaluates the
steering direction and calculates the corresponding wheel-speed outputs.
When the steering angle is approximately zero, the model provides equal
wheel-speed references. For non-zero steering angles, different inner
and outer references are calculated according to the turning geometry.

The generated algorithm is not directly responsible for task scheduling,
hardware access, or shared-data synchronization. These responsibilities
remain outside the model and are handled by the wrapper and surrounding
component architecture.

A simplified model figure should be used instead of reproducing several
detailed Simulink screenshots. The purpose of the figure is to explain
the input--model--output relationship, not the internal appearance of
the development tool.

## C. Mapping to the Proposed Architecture

The electronic differential implementation maps to the generic
architecture as follows:

  -----------------------------------------------------------------------
  Generic Architecture Element        Electronic Differential Reference
                                      Implementation
  ----------------------------------- -----------------------------------
  Basic Software                      Hardware/ADC interface components

  Model-Based Software                Ackermann electronic differential
                                      model

  Application Software                Steering, gas, brake, validation,
                                      and command-processing components

  Shared Data Interface               SharedSignalStore

  Model Integration Interface         Ackermann wrapper / MBD runner

  Execution Platform                  FreeRTOS

  Target Platform                     STM32-based embedded platform

  Runtime Observation                 SEGGER SystemView
  -----------------------------------------------------------------------

This mapping is important because it separates the paper's architectural
proposal from the specific case study. The generic architecture defines
the roles and interaction rules; the electronic differential supplies
one concrete realization of those roles.

The case study therefore demonstrates three integration boundaries:

1.  **hardware-to-software:** sensor/input data are acquired by BSW and
    published as raw data;
2.  **software-to-model:** MBSW reads the required inputs, invokes the
    generated model, and publishes processed outputs; and
3.  **model-to-application:** ASW consumes model outputs, applies
    application-level rules, and publishes final command data.

## Thesis Basis

-   Section 3.1 --- Ackermann Steering Geometry-Based Mathematical
    Modeling
-   Sections 3.2 and 3.4
-   Section 4.2
-   Thesis Figs. 3.1--3.3
-   Generated model code and wrapper implementation
