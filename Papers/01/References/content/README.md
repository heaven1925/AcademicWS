# IEEE Paper Draft Package

## Working Title

**A Hybrid Model-Based and Component-Based Embedded Software
Architecture for Real-Time Systems**

## Research Question

**Can model-generated control logic and manually developed
component-based embedded software be systematically integrated within a
real-time software architecture?**

## Paper Logic

``` text
Proposed Approach
Generic Hybrid Embedded Software Architecture
        ↓
Reference Implementation
FreeRTOS + Handwritten C + Model-Generated C
        ↓
Case Study
Ackermann-Based Electronic Differential
        ↓
Evaluation
Real-Time Execution + Functional Scenarios + Verification Evidence
```

## Files

-   `00_Abstract_and_Index_Terms.md`
-   `I_Introduction.md`
-   `II_Related_Work.md`
-   `III_Proposed_Hybrid_Embedded_Software_Architecture.md`
-   `IV_Reference_Implementation.md`
-   `V_Case_Study_Electronic_Differential_Control.md`
-   `VI_Experimental_Setup_and_Evaluation.md`
-   `VII_Results_and_Discussion.md`
-   `VIII_Conclusion.md`
-   `REFERENCES_Draft_Notes.md`

## Draft Status

These files are **content drafts derived from the MSc thesis**,
reorganized according to the planned IEEE conference-paper structure.
They are not yet the final publication text.

The following items still require separate work before submission:

1.  current external literature review and finalized Related Work;
2.  verified IEEE citations and bibliography;
3.  exact equations and notation formatting;
4.  final redesigned figures and captions;
5.  extraction of any available quantitative RTOS timing data;
6.  page-limit reduction after insertion into IEEEtran;
7.  overlap/self-plagiarism review against the thesis;
8.  final language and technical consistency review.

## Key Positioning Rule

The paper should not present Ackermann steering geometry as the novelty.

The intended contribution is the **systematic integration of
model-generated control software and manually developed component-based
embedded software within an RTOS-based layered architecture**. The
electronic differential is the reference case study used to demonstrate
and evaluate this architecture.
