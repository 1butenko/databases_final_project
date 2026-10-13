# Team Project A Database for a Real Process

Build and defend a database that supports one complete process in a real, unfamiliar domain. Research how the
process works, define a manageable scope, and show that your model supports useful queries, correct updates,
and justified performance decisions.

This team project replaces the intermediate test and final exam and is worth **40 course points**:
**30 for the team result and 10 for each student's individual contribution and understanding**.
The four individual assignments retain their combined 60 points. The base course total remains 100 points.

## Project materials

| Material | What it covers |
| --- | --- |
| [Topic catalogue](topics.md) | Short descriptions linking to 12 detailed scenario cards; original topics are also welcome. |
| [Grading](grading.md) | Team and individual criteria, point allocations, and required assessment evidence. |
| [Timeline](timeline.md) | Milestones, pre-review, submission freeze, defence format, and date confirmations. |
| [Optional report outline](report-outline.md) | A structure for domain research, technical evidence, contributions, and AI disclosure. |

GitHub destination: [databases_final_project](https://github.com/VRudenko-KSE/databases_final_project).
Once published, read these documents directly on GitHub or download the repository. Submit the completed project through Moodle;
this shared repository contains course instructions, not team submissions.

## Teams and topic selection

Work in a team of **3–4 students from the same practical group**. Every member must make an identifiable
technical contribution and explain it during the presentation.

Choose a scenario from the [topic catalogue](topics.md), or propose your own domain and scenario.
Each catalogue card gives context, process steps, possible difficult cases, scope boundaries, and research
questions. Use these to prepare your own proposal; the examples do not add to the minimum requirements below.
Different teams within a practical group must have different scenarios. Domains may repeat within a group;
the same scenarios may be used in different practical groups.

Register your team, scenario, and scope with your TA in Weeks 5–6. Submit a short proposal covering:

- the user and the problem they need to solve;
- the process's starting conditions, main steps, and final result;
- alternative outcomes and possible errors;
- what your project includes and excludes; and
- your starting sources and explicit modelling assumptions.

The TA checks that the scenario is distinct, feasible, and suitable for the technical requirements below.
Both catalogue topics and original proposals go through this scope check. Topic titles do not prescribe a schema.

## Domain research and scope

Use public sources to understand the selected process. Cite the pages you relied on and distinguish sourced facts
from your team's assumptions. Simplify the domain explicitly and consistently. A complete implementation of an
institution, its regulations, or its external systems is outside the project scope.

Use synthetic data. Describe the expected workload: common operations, approximate data volume, and which
reads or updates matter most. These may be justified scenario assumptions rather than measurements of a real service.

PostgreSQL is the standard course environment. Demonstrating the process through SQL is sufficient; an application
interface is optional and carries no separate marks. Provide SQL that can recreate your work in a fresh database.

## Minimum technical requirements

<!-- rumdl-disable MD013 -->

| Area | Required evidence |
| --- | --- |
| Complete process | One successful end-to-end scenario and at least **2 alternative or error cases**. State the expected results and show what happens. |
| Relational model | Aim for **8–12 meaningful tables**. Explain entities, relationships, key choices, and normalization decisions. Agree a justified departure from the range with your TA; it is not a rigid upper or lower limit. |
| Data integrity | At least **3 substantive business rules**, with their enforcement mechanism and checks demonstrating what happens when each rule is violated. |
| Queries | SQL answering at least **4 distinct business questions**. The set must include meaningful joins and aggregation. Explain the meaning of each result row. |
| Transaction | At least **1 implemented transaction with multiple changes that must succeed together**. Demonstrate successful commit and rollback after an error, including the resulting database state. |
| Concurrent access | At least **1 scenario involving two concurrent users or transactions**. An ordered diagram or interleaving table is sufficient if it identifies the conflict, the threatened rule, the protection mechanism, and the expected result. |
| Performance | Analyse plans for **2 important queries**. Include at least **1 controlled before/after experiment with a change to indexing**, preserving query meaning and checking the results. |
| Reproduction | Instructions, schema, synthetic data or a repeatable generator, and executable SQL sufficient to recreate and inspect the submission. |

<!-- rumdl-enable MD013 -->

All tables must have a purpose in the selected process. Explain primary and candidate keys, foreign keys,
uniqueness, optional relationships, and relevant constraints. Composite keys and many-to-many relationships
should follow the domain; there is no separate quota for them.

For each business rule, identify whether the database enforces it directly or whether a documented transaction
or other process is responsible. A written assertion that a rule holds does not substitute for enforcement evidence.
One check may support more than one requirement when the connection is explicit.

### Transactions and concurrent access

Show the statements belonging to your transaction, why they must form one unit, and the relevant state before
and after execution. The rollback demonstration must show that the failed operation leaves no partial result.

For concurrent access, explain the sequence of actions by participants T1 and T2. Identify the concrete constraint,
locking approach, isolation choice, or other mechanism that protects the rule, and connect it to your schema or
transaction SQL. Explain whether a participant waits, fails, retries, or observes a particular result as appropriate.
A correct schematic demonstration can earn full credit; running two live sessions is recommended but optional.

### Index investigation

Choose data volume and distribution that make the workload and observations interpretable. Record row counts,
relevant query parameters, the baseline, and the changed index configuration. Include readable plans and compare
the work performed, observed execution evidence, and the implications for updates or storage.

The final number of indexes is domain-dependent. There is no fixed index quota, required scan type, or minimum
speedup. Explain which indexes you keep and why. An experiment that leads you to reject an additional index can
earn full credit when the comparison and reasoning are sound. Keep genuine observations, including inconclusive ones.

## Project timetable

See the [timeline](timeline.md) for milestones, the Week 10 pre-review, the submission freeze, and defence arrangements.
Final defences are planned for Week 13, subject to coordinator confirmation. Final files are due five calendar
days before the first defence in your practical group.

## Submission

Submit one team ZIP to the designated Moodle activity. Include:

- a short setup guide with the team, practical group, database version, and execution order;
- SQL for schema creation, data loading or generation, queries, transactions, checks, and index experiments;
- one report containing domain sources and assumptions, the model diagram, business rules, results, the concurrency
  explanation, and performance evidence;
- the contribution record for all members and the AI disclosure; and
- the presentation used at the defence.

SQL may be split into sensible files or clearly labelled sections. Use a readable report format; export a
Google Doc to PDF for submission. The [report outline](report-outline.md) is optional.
Keep the package self-contained. Include synthetic data or generation instructions rather than a database dump.

The activity announcement will specify the accepted upload size, submission route, and arrangements for technical
difficulties, late work, or missed defences. Contact course staff promptly if you cannot meet the published arrangements.

## Contribution record and defence

Keep one shared contribution table. For each member, record their responsibility, links to concrete submitted
artifacts, an important decision, and how they checked the result. Shared or pair work is welcome; explain each
person's role. Commit counts are not a measure of contribution.

Each team has **10 minutes to present**, followed by **5 minutes for questions about the presentation**.
An additional **5 minutes is reserved for individual clarification when needed**. Scheduling uses a 20-minute slot.

Every member must explain a technical contribution during the initial 10 minutes. Agree the speaking order and
time allocation within the team. Introductions and slide navigation alone do not provide evidence of technical
understanding. Include a demonstration of the complete process.

Questions may be addressed to the member responsible for the relevant decision. Individual marks draw on the
contribution record, the presentation, and answers where needed. Students explain their work independently,
without live help from another person or an AI tool. Extra questions carry no automatic penalty or bonus;
full individual credit is available without using the reserve.

## Assessment

The [grading guide](grading.md) gives the full rubric: **30 shared team points + 10 individual points**.
It explains the evidence for each criterion, partial credit, and how individual results can differ within a team.
The Week 10 pre-review carries no separate points.

## AI use and authorship

AI may help you explore a domain, understand concepts or errors, and develop limited code or text fragments.
Disclose that assistance and any retained fragments. Your team must formulate the model, requirements,
technical decisions, interpretation of evidence, and conclusions. Do not delegate the complete schema,
query set, report, or project to a generator.

Generating DDL from your own model through a database tool or IDE is allowed. Inspect the output and take
responsibility for its constraints and behaviour. If generative AI is involved, disclose it as well.

Include an AI disclosure section or file recording the tool, date, original prompts, affected passages or files,
and how the team checked and revised the output. If no generative AI was used, state that explicitly.
Every member must be able to explain the work they claim. These permissions apply to this project;
the existing instructions for the four individual assignments remain in force.
