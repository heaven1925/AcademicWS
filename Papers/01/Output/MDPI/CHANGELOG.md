# CHANGELOG - MDPI revision (guide groups 1-6)

Scope: targeted edits to the MDPI project (`Output/MDPI`) according to `revision-guide/MDPI_Paper_Revision_Guide.md`. No experiments, measurements, data, or references were added. Labels (`sec:`, `eq:`, `fig:`, `tab:`, `lst:`) and citation keys were kept; `eq:rm` was removed together with its paragraph (no remaining references).

## Changed files

| File | Group | Change | Source evidence |
|---|---|---|---|
| sections/03-approach.tex | 1 | SSS described as a lightweight concept inspired by AUTOSAR sender-receiver mechanisms; explicitly not a full RTE. | Guide section 2; reviewer note "RTE equivalence overstated" |
| sections/03-approach.tex | 1 | Added snapshot-consistency vs. cross-cycle freshness sentence after the `eq:ops` explanation. | Guide 2B; reviewer note "snapshot is not same cycle" |
| sections/03-approach.tex | 2 | Wrapper scope: simple wrapper assumes integer multiple $T_s = N\,T_M$; holding of most recent outputs; other sample-time relations need a different strategy. | Guide 2A; reviewer note "T_s = N T_M integer multiples only" |
| sections/03-approach.tex | 4 | Schedulability sentence replaced by scope statement (analysis not claimed in this paper). | Guide 4A; reviewer note "RTA must include SM/OSM, timer task, mutex blocking, jitter" |
| sections/04-implementation.tex | 2 | Wrapper paragraph: "last valid outputs" replaced by "outputs of the most recent step"; output before first step described as initialize() state, not a validated result. Listing and TODO(data) comments kept unchanged. | Guide 2B; reviewer note "wrapper first-output ambiguity" |
| sections/06-evaluation.tex | 3 | "each of its 19 component requirements is linked one-to-one" removed; traceability described as a matrix/structure. | Guide section 4; reviewer note "one-to-one traceability inaccurate" |
| sections/06-evaluation.tex | 3 | Pipeline claim no longer implies specific coverage/CCN/Cppcheck numbers; states the recorded CI run completed under the gate policy. | Guide 4; reviewer note "lifecycle evidence uneven" |
| sections/06-evaluation.tex | 3 | Explicit scope sentence: evidence applies to the representative component only, not all model-generated code. Stub wording softened to "where appropriate". | Guide 4 (critical note) |
| sections/06-evaluation.tex | 3 | Caption of fig:verifexample replaced with the guide caption (illustrative test; representative workflow). | Guide 4 caption |
| sections/07-discussion.tex | 4 | Real-Time Behavior rewritten; `eq:rm` utilization test removed (no remaining references to it); claim limited to observed organization, no guarantee. | Guide 4B |
| sections/07-discussion.tex | 6 | Integration subsection replaced with the integration-contract paragraph; added the feasibility-scope paragraph. | Guide 6A, 6B |
| sections/07-discussion.tex | 6 | Limitations rewritten (feasibility vs. effectiveness, no superiority, HIL/fault injection/portability out of scope). | Guide 6C |
| sections/07-discussion.tex | 6 | Research-question closing sentence extended; (i)-(v) kept. | Guide 6D |
| sections/07-discussion.tex | 6 | Table tab:comparison: row "Tooling effort" renamed "Tooling characteristics"; "high (configuration toolchain)" changed to "extensive configuration toolchain"; AUTOSAR "most complete" changed to "comprehensive". | Guide 6E |
| figures/fig-lifecycle.tex | 5 | Boxes widened (24 mm), minimum height 12 mm, footnotesize; manual hyphenation removed (requirements, Implementation). Stage order and arrows unchanged. | Guide 5A |
| figures/fig-verification-example.tex | 5 | CI pipeline re-laid out: label moved above the row, stage width 24 mm, 6 mm spacing, gate font \scriptsize (was \tiny) so gate texts no longer overlap. Panels (a)-(c) and all gate texts unchanged. | Guide 5D |
| sections/08-conclusion.tex | 6 | Reviewed; already matches the three outcomes (approach, feasibility in one case study, future work). Not changed. | Guide 6F |

## Not changed (by design)

- figures/systemview-trace.png: raw SystemView trace, no excess margins; kept as is (guide 5B).
- figures/scenario-*.png and figures/scripts/plot_scenarios.py: no CSV data available; no re-plotting (guide 5C).
- Table tab:rtevidence and fig:systemview: unchanged in this pass.
- Keywords in main.tex: not changed in this pass (see UNRESOLVED_ITEMS.md).

## Build

- Command: tools/build.ps1 Papers/01/Output/MDPI (pdflatex, bibtex, pdflatex x2).
- Result: 17 pages, no undefined references or citations in the final log.
- Warnings remaining: one overfull hbox (about 41 pt) in the verification-section paragraph region; BibTeX warnings for string "jan" and a number without series for schaefer2021future (pre-existing bibliography entries; not changed).
- Visual check of figure layout: not performed (no PDF rasterizer available in the environment); check fig-lifecycle and fig-verification-example in the PDF.

# CHANGELOG - MDPI submission pass (2026-11-24)

Target: Applied Sciences (`applsci`). Package: `Submission/upload/` (manuscript.tex, manuscript.pdf, manuscript.zip with README.txt), generated by `tools/mdpi-submission.ps1`.

| File | Change |
|---|---|
| main.tex | Journal option `applsci`; single-affiliation author block, postal code 35040; abbreviations removed from the abstract; MDPI back matter (contributions, funding: none, IRB/consent: n.a., data on request, thesis + GenAI statement, no conflicts, abbreviations); references in `adjustwidth` + `\PublishersNote{}`; duplicate `\bibliographystyle` removed (set by mdpi.cls). |
| references.bib | Rewritten for mdpi.bst: DOIs verified on Crossref and added (28 entries), ISO 4 journal abbreviations, "Proc." removed from booktitles, web sources as `www` + `urldate`, SAE paper as technical report, invalid `month = jan` removed; thesis entry `ertekin2026thesis` added. |
| sections/01-introduction.tex | Sentence stating that the article is based on the first author's master's thesis. |
| sections/03, 05, 06 | "Adapted from [thesis]" in the captions of the six thesis-derived figures; `Fig.~` replaced by `Figure~`. |
| sections/03-approach.tex | "; The resulting" corrected; symbols of `eq:modelrate` defined after the equation. |
| sections/06-evaluation.tex | Table `tab:rtevidence` re-laid out (full width, three columns, ragged right); duplicated caption prefix of `fig:verifexample` removed; TODO comments removed. |
| sections/07-discussion.tex | "hardware-in-the-loop (HIL)" defined at first use. |
| sections/08-conclusion.tex | Section renamed "Conclusions". |

Build: 18 pages, no LaTeX/BibTeX errors or warnings, no overfull boxes; the zip compiles standalone with pdflatex -> bibtex -> pdflatex x2.
Not changed: Figure 8 layout (by request).
Definitions/ updated to the MDPI template of 12 November 2026 (mdpi.cls v6.5a -> v6.5e; journalnames.tex updated; mdpi.bst and the other style files unchanged apart from line endings). Output: same text and page count, minor line-break shifts on a few pages.

# CHANGELOG - Editor request "shared data" (2026-11-30)

Request (Applied Sciences Editorial Office, 2026-11-30): clarify the term "shared data" (public dataset, repository, data shared between collaborators, or other) and state whether the data are available in a repository. Reply within 2 days by e-mail, CC applsci@mdpi.com.

| File | Change |
|---|---|
| main.tex | Abstract: "shared data interface" -> "shared runtime data interface". |
| main.tex | Data Availability Statement: no external, third-party, or public datasets were used; "shared runtime data" defined as signals exchanged between software tasks at runtime; source code of the case-study application in the GitLab repository eds_application (https://gitlab.com/heaven1925/eds_application); other data on request. |
| sections/03-approach.tex | Lifecycle stage (5): "shared data interface" -> "shared runtime data interface". |
| sections/03-approach.tex | P5 renamed "controlled shared runtime data"; definition added (signals exchanged in memory at runtime through the Shared Signal Store, Section 3.2) and a sentence stating that the term does not refer to an external or publicly available dataset. |
| sections/07-discussion.tex | "ownership and consistency of shared data" -> "... of shared runtime data". |

Not changed: "Shared Signal Store" (component name), figures, cover letter, IEEE version (`Output/LaTeX`).

Tracked-changes PDF for the supervisor: `Revision/2026-11-30-shared-runtime-data/manuscript-changes.pdf` (deleted text red and struck through, new text blue). Generated with `latexdiff-so` against the submitted `Submission/upload/manuscript.tex` (commit 9ba739b), then `markup-cleanup.pl` (abstract marked by hand because latexdiff does not compare the preamble; renames shown as whole-phrase replacements; old data statement struck through).

Build (MiKTeX, installed 2026-11-30): 18 pages; no errors, undefined references, overfull boxes, or BibTeX warnings; zip compiles standalone (pdflatex -> bibtex -> pdflatex x2). fancyhdr `\headheight` warnings come from the current fancyhdr release and are identical for the unmodified source.
