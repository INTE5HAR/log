# From Programming Beginner to Data Science with Rust

## What you'll learn

You'll start by writing small Rust programs, then use Rust and SQL to clean data,
answer questions, build reproducible pipelines, and evaluate machine-learning models.

**Suggested pace:** 8–10 hours per week for about 12 months. That’s enough time to
build a solid portfolio, not a deadline for becoming an expert. Expertise comes
from working with unfamiliar data, investigating wrong results, and maintaining
projects after the first version works.

**Core stack:** Rust + SQL + Git → Polars + Parquet → statistics + machine learning.  
**Optional later:** DuckDB, Arrow, DataFusion, and Python interoperability.

All phases have free resources. Coursera's free access varies by course and can
change: look for an audit or preview option, but don't pay to complete this
roadmap. Use the linked free alternatives if the available preview is too limited.

## Roadmap at a glance

| Phase | Suggested time | What you'll build |
|---|---:|---|
| 1. Programming with Rust | Weeks 1–6 | A command-line expense summarizer |
| 2. SQL and tabular data | Weeks 7–11 | A sales analysis with SQL and Rust |
| 3. Data analytics with Polars | Weeks 12–18 | A repeatable public-data report |
| 4. Statistics and visualization | Weeks 19–25 | An analysis that quantifies uncertainty |
| 5. Machine learning | Weeks 26–34 | An evaluated model compared with a baseline |
| 6. Data engineering and performance | Weeks 35–42 | A tested CSV-to-Parquet pipeline |
| 7. Capstone | Weeks 43–52 | An end-to-end project someone else can reproduce |

**How to study:** Spend about 2 hours reading or watching, 4–6 hours coding, and
1–2 hours testing and writing notes each week. Move on when you can do the phase's
checkpoint without copying a tutorial.

---

## Phase 1 — Learn programming with Rust

**Learn in this order:** variables and types → conditions and loops → functions →
vectors and strings → structs and enums → ownership and borrowing → `Option` and
`Result` → iterators → basic tests.

### Free resources

- [Install Rust](https://www.rust-lang.org/tools/install) — install the stable toolchain.
- [The Rust Programming Language](https://doc.rust-lang.org/book/) — read Chapters
  1–6 first; return for collections, error handling, testing, and iterators as needed.
- [Rustlings](https://github.com/rust-lang/rustlings) — short exercises to do
  alongside the book, not after finishing it.
- [GitHub Skills](https://skills.github.com/) — start with *Introduction to GitHub*.

### Build: Expense summarizer

1. Store five expenses in a vector and calculate their total.
2. Add a struct for the category and amount. Use integer cents for money.
3. Read a CSV file using the [`csv` crate](https://docs.rs/csv/). Print totals by category.
4. Handle missing files and invalid amounts with useful error messages.
5. Add tests for an empty file, an invalid row, and correct category totals.

**Checkpoint:** You can explain why a function might borrow data instead of
taking ownership, and you can use `cargo run` and `cargo test` without a tutorial.

---

## Phase 2 — Learn SQL and how tables behave

**Learn:** filtering, grouping, joins, `NULL`, common table expressions, and window
functions. Pay special attention to what one row represents and whether a join
changes that: joining orders to line items can multiply order-level totals.

### Free resources

- [SQLBolt](https://sqlbolt.com/) — interactive lessons for basic SQL.
- [PostgreSQL window function tutorial](https://www.postgresql.org/docs/current/tutorial-window.html)
  — learn ranking and running totals after you’re comfortable with `GROUP BY`.
- [DuckDB CSV documentation](https://duckdb.org/docs/stable/data/csv/overview.html)
  — query local files without setting up a database server.

### Build: Sales analysis

Create small `customers`, `orders`, and `order_items` tables. Write SQL to calculate
monthly revenue, rank products, and identify repeat customers. Recreate one result
in Rust and compare outputs. Add a test case where one order has multiple items.

**Checkpoint:** You can explain when to use `LEFT JOIN` rather than `INNER JOIN`,
predict whether a join will multiply rows, and check a result by hand on tiny data.

---

## Phase 3 — Analyze real data with Polars

**Learn:** schemas and data types, missing values, deduplication, dates, joins,
grouped aggregations, lazy queries, and the difference between CSV and Parquet.

### Free resources

- [Polars user guide](https://docs.pola.rs/) — select **Rust** on pages that offer a
  language switch.
- [Polars Rust API](https://docs.rs/polars/) — consult the docs for the version in
  your `Cargo.toml`; some examples require enabling Cargo features.
- [Our World in Data: Grapher data API](https://docs.owid.io/projects/etl/api/csv-api/)
  — downloadable data with associated metadata.
- [Plotters](https://github.com/plotters-rs/plotters) — generate charts in Rust.
  Exporting a CSV and charting it in LibreOffice Calc is also fine.

### Build: A public-data report

Pick one narrow question, such as how electricity generation from renewables has
changed in three countries. Import the data, check the units and coverage, clean
it, and save a Parquet file. Produce a summary table and two charts. Document how
you treated missing observations and why they aren't necessarily zero.

**Checkpoint:** Another person can regenerate your report from your README, and
you can trace a number in the report back to its source rows.

---

## Phase 4 — Learn statistics and communicate uncertainty

**Learn:** distributions, sampling bias, mean versus median, standard deviation,
correlation versus causation, confidence intervals, effect sizes, and basic
linear regression. Learn what each method assumes before using it.

### Free resources

- [OpenIntro Statistics](https://www.openintro.org/book/os/) — free textbook and
  exercises.
- [Khan Academy: Statistics and Probability](https://www.khanacademy.org/math/statistics-probability)
  — use this when you need more practice with a concept.
- [StatQuest on YouTube](https://www.youtube.com/@statquest) — watch explanations
  of confidence intervals, regression, and hypothesis testing.
- [Coursera: Introduction to Statistics](https://www.coursera.org/learn/stanford-statistics)
  — optional if free access is available; OpenIntro covers the core material.

### Build: A report with uncertainty

Use a public dataset to compare two groups on a measurable outcome. State your
question and define the unit of analysis before calculating. Show the raw
distribution, estimate the difference, and report an appropriate confidence
interval. Explain how sample selection and missing data could change the result.

**Checkpoint:** You can explain why a statistically significant difference may
be too small to matter and why an observational comparison need not be causal.

---

## Phase 5 — Build and evaluate machine-learning models

**Learn:** features and targets, train/validation/test splits, naive baselines,
overfitting, data leakage, and metrics. Start with linear regression and simple
tree-based models; leave neural networks for later.

### Free resources

- [An Introduction to Statistical Learning](https://www.statlearning.com/) —
  free textbook downloads; focus on regression, classification, and resampling.
  Read for concepts even if you don't use the language shown in the labs.
- [Google Machine Learning Crash Course](https://developers.google.com/machine-learning/crash-course)
  — start with regression, classification, and generalization.
- [Coursera: Machine Learning Specialization](https://www.coursera.org/specializations/machine-learning-introduction)
  — optional; check the individual courses for free access. Use Google’s course
  and the free textbook if auditing isn't available.
- [SmartCore](https://docs.rs/smartcore/) or [Linfa](https://github.com/rust-ml/linfa)
  — choose one based on the algorithm you need. Don't learn both at once.
- [3Blue1Brown: Essence of Linear Algebra](https://www.3blue1brown.com/topics/linear-algebra)
  — learn vectors and matrices as they come up.

### Build: Predict next-day bike rentals

Use the [UCI Bike Sharing dataset](https://archive.ics.uci.edu/dataset/275/bike+sharing+dataset).
Define your prediction time and use only inputs available then: calendar features
are fine, but actual weather or rental totals from the day you're predicting
aren't. Compare a simple baseline (such as the previous week's same-day count)
with a trained model.

- Split chronologically so training data comes before validation and test data.
- Fit preprocessing on training data only. Use validation data to select the
  model, then evaluate it on the held-out test period.
- Report mean absolute error (MAE) for both models and inspect when each fails.
  If the trained model loses to the baseline, say so.

**Checkpoint:** You can explain why a random split can mislead on this task and
why a better validation score may not translate into a better final model.

**Career note:** Rust is useful for building dependable data tools and fast
pipelines. SQL is worth learning from the start. If roles you want frequently
list Python, add basic pandas and scikit-learn after this phase so you can work
with the tools those teams already use.

---

## Phase 6 — Build data pipelines and measure performance

**Learn:** modular Rust, schema validation, repeatable ingestion, useful logging,
integration tests, columnar storage, and benchmarking. Learn concurrency only
after measuring a bottleneck it could plausibly solve.

### Free resources

- [Rust By Example](https://doc.rust-lang.org/rust-by-example/) — revisit error
  handling, traits, and testing as your project grows.
- [Apache Arrow columnar format](https://arrow.apache.org/docs/format/Columnar.html)
  — learn how columnar data is represented in memory.
- [Apache DataFusion user guide](https://datafusion.apache.org/user-guide/introduction.html)
  — explore when you want to embed a SQL query engine in a Rust application.
  Polars or DuckDB is enough to complete this phase.
- [Criterion.rs](https://github.com/bheisler/criterion.rs) — benchmark Rust code
  with repeated, measurable runs.

### Build: A CSV-to-Parquet pipeline

Read a public dataset, validate its schema, log rejected rows, and write clean
Parquet output. Add tests for corrupt files, duplicate records, and schema changes.
Run the pipeline twice with the same input and verify the resulting data matches.

Benchmark the same filtered aggregation on CSV and Parquet. Record the data size,
hardware, query, and timing method. Verify both queries return equivalent results
before comparing speed.

**Checkpoint:** You can identify a measured bottleneck and explain what changed
after an optimization. A finding of “no meaningful improvement” is valid.

---

## Phase 7 — Ship a capstone

Pick one question, not a stack of libraries. Good options:

- **Transit analytics:** Which routes and time windows have the most variable trips?
  Define how you measure variability and explain gaps in coverage.
- **Energy forecasting:** Does a model predict next-day demand better than a
  seasonal baseline on a held-out period?
- **Data engineering:** Can a Rust CLI turn messy monthly CSV releases into
  validated Parquet tables that support reproducible SQL reports?

### Definition of done

- [ ] The README starts with the question, the main finding, and how to rerun it.
- [ ] Data sources, versions or download dates, licenses, and limitations are recorded.
- [ ] One documented command or a short sequence rebuilds the outputs.
- [ ] Tests cover data transformations and at least one failure case.
- [ ] The report uses charts or tables to support its claims.
- [ ] Model projects report a baseline and held-out results.
- [ ] Performance projects report reproducible benchmarks and verify equivalent output.
- [ ] Someone else has tried the instructions, and you've fixed what tripped them up.

## Beyond the first year

Choose a direction based on the work you enjoyed:

| Direction | What to practice next |
|---|---|
| Analytics | Advanced SQL, metric design, dashboards, and explaining trade-offs |
| Applied data science | Experiment design, time-series validation, model calibration, and monitoring |
| Data engineering | Incremental ingestion, schema evolution, pipeline observability, and query plans |
| Rust data tooling | Arrow internals, profiling, library API design, and open-source contributions |

A good next milestone is to maintain a project through a real change: ingest a
new data release, fix an incorrect result, or update a dependency without
breaking outputs. Write down how you diagnosed the problem and what test now
prevents it from recurring.

## Start this week

1. Install Rust and run `cargo new expense_summary`.
2. Read Chapters 1–3 of the Rust Book and try the corresponding Rustlings exercises.
3. Write a program that prints the total of five hard-coded expenses in cents.
4. Commit it to Git with a README that shows `cargo run`.
5. Next week, add categories and calculate a separate total for each.
