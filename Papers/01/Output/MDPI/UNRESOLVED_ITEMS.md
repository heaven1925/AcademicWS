# UNRESOLVED ITEMS - MDPI revision

Items that cannot be verified or completed from the available sources. None of these were filled with invented values.

## Data and measurements

1. **Raw SystemView recording (.SVDat) is absent.** Execution time, jitter, CPU utilization, and deadline-miss values are not reported (tab:rtevidence). Needed to fill those rows. Note (2026-11-30): 17 .SVdat recordings exist in the public GitLab repository eds_application (EDSRecords/); they could be used to fill these rows.
2. **Scenario CSV files are absent** (figures/data/scenario-*.csv). Fig. 8 cannot be re-rendered with figures/scripts/plot_scenarios.py; the existing PNG figures were kept unchanged.
3. **Full task set for response-time analysis is missing.** Formal RTA would need SM/OSM, timer-service task, mutex blocking, and release jitter (not claimed in this revision).
4. **Coverage and CCN values** are not in the source. The text no longer states numbers; the TODO(data) comment in 06-evaluation.tex remains.
5. **Output of the recorded CI run** (exact coverage, CCN, Cppcheck counts) is not confirmed against artifacts.

## Configuration

6. **configTICK_RATE_HZ** (tick rate) is not verified in the source; no value is stated.
7. **MBSW period and N / T_M**: source gives MBSW = 5 ms, older wrapper comments give 10 ms / 20 ms. TODO(data) in 04-implementation.tex remains; the confirmed build must be stated.
8. **SM task priority** is not known from the source.
9. **N >= 1 guard**: the wrapper listing has no check for N = 0 (modulo by zero). Not added to the code; the guide asks that it not be described as implemented unless it is.
10. **Output validity policy before the first step**: not defined in the source; the text states that none is defined for this interval.
## Layout and figures

11. **Visual check of the revised figures** (fig-lifecycle, fig-verification-example) and the one overfull hbox (about 41 pt) was not performed visually; no PDF rasterizer was available in this environment.
12. **Keywords**: the reviewer suggested component-based development; main.tex keywords were not changed in this pass.

## Project structure

13. **MDPI declaration sections** are now in main.tex (journal: applsci). Author contributions, funding (none) and conflicts of interest (none) confirmed by the authors. GenAI statement in Acknowledgments written generically (no tool name/version); MDPI may ask for the tool names during review.

Note: the `% TODO(data)` / `% TODO(fig)` source comments were removed from the sections; the open data items they referred to are items 1-10 above.
14. **LaTeX/ and LaTeX.zip** are the IEEE sources. The guide's file paths refer to them, but the MDPI sources live in Output/MDPI; the IEEE version was not updated in this pass.
15. **BibTeX warnings**: resolved in the submission pass (2026-11-24).
16. **MDPI class files**: updated to the 12 November 2026 template (mdpi.cls v6.5e, 2026-11-09) on 2026-11-24; previous v6.5a kept in templates/mdpi/old/.

## Editor request 2026-11-30

17. **GitLab repository (resolved 2026-11-30).** https://gitlab.com/heaven1925/eds_application was made public and verified (HTTP 200). Besides the application source it holds 17 SystemView recordings (EDSRecords/*.SVdat), test scenarios (ApplicationTesting/), and variable-viewer recordings (EDSVarViewer/). The Data Availability Statement mentions only the source code (author decision).
