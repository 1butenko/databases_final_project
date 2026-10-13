# Team Project Grading

[Project brief](README.md) · [Timeline](timeline.md)

The project is worth **40 course points**: a shared team result out of 30 plus an individual result out of 10.
It replaces the intermediate test and final exam; the four individual assignments retain their combined 60 points.

## Shared team result

<!-- rumdl-disable MD013 -->

| Criterion | Points | Evidence for full credit |
| --- | ---: | --- |
| Domain and scope | 4 | Sources, explicit assumptions, a coherent process, and manageable boundaries are connected to the requirements. |
| Model and schema | 8 | Entities, relationships, keys, constraints, and normalization choices fit the process and have clear explanations. |
| Implementation and correctness | 12 | Working process and required queries /4; business-rule and error checks /4; implemented transaction /2; concurrency reasoning /2. Evidence is reproducible. |
| Indexes and performance reasoning | 6 | Plans for two queries, a controlled index comparison, and a justified final recommendation tied to the workload. |
| **Team subtotal** | **30** | Shared result for the team. |

## Individual result

| Criterion | Points | Evidence for full credit |
| --- | ---: | --- |
| Demonstrated contribution | 4 | A substantive technical contribution is traceable to the submission and the student's role is clear. |
| Understanding of own decisions | 4 | The student explains their choices, relevant alternatives or limitations, and how they checked their work. |
| Understanding of the whole process | 2 | The student explains how their contribution connects to the complete process and other parts of the model. |
| **Individual subtotal** | **10** | Awarded separately to each member. |

<!-- rumdl-enable MD013 -->

Each student's project mark is the team subtotal plus their individual subtotal, with a maximum of **40**.
Presentation polish, a graphical interface, extra tables, and extra indexes do not earn separate points.
Assessors award partial credit for evidence meeting part of a criterion and explain the missing elements.
The formative pre-review does not contribute points or introduce an additional graded assessment.

## Performance scoring

The six performance points cover plans for two important queries /2, a controlled before/after index
experiment /2, and a workload-based recommendation /2. A justified decision to reject an additional index
can earn full credit. There is no required speedup, scan type, or final index count.

## Evidence and individual marks

Use the [technical requirements](README.md#minimum-technical-requirements) to plan the evidence for each criterion.
A correct schematic concurrency demonstration can earn the full concurrency mark; live execution in two
sessions is optional. Commit and rollback evidence for the implemented transaction must be reproducible.

Every member must explain a substantive technical contribution during the presentation. Individual marks
use the contribution record, submitted artifacts, explanation, and answers when needed. Commit counts and
speaking time are not scoring formulas. Paired work is valid when each person can explain their role.

For example, a team result of 24/30 with individual results of 8/10 and 6/10 produces final marks of 32/40
and 30/40 for those students. Extra clarification questions carry no automatic penalty or bonus.
