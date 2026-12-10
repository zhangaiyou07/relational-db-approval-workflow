# Document Versioning & Approval-Workflow Database

A relational database for **ACME Simulators**, a company that builds driving simulators. It stores the test and
training documents that run on each simulator and makes sure every client project only ever deploys an
**approved, immutable version** of each document.

**21 tables · 3NF · MySQL 8 / MariaDB · 20 analytical queries**

![Entity relationship diagram](docs/er-diagram.png)

---

## Problem

ACME's clients configure a simulator by choosing a vehicle (**Product**, with options such as engine and
transmission) and a simulator setup (**Platform**, with options such as 4D support). Each order is a **Project**.

The instructions and test steps for each simulator live in small reusable **Documents**. Those documents change
often, so the business needs to:

- version every change and keep a full audit trail of who changed what
- stop two people from editing the same document at once
- require review and approval before a version can be published
- know exactly which approved version each client project is running
- record Pass / Fail / N/A test results from both ACME engineers and client instructors

## Design

**Document lifecycle**

```
Lock → Draft → Version → Submit for review → Approve / Reject → Publish (release_id)
```

Key design decisions:

| Decision | Why |
|---|---|
| `DocumentRow` (stable identity) is separate from `RowContent` (content per version) | A row keeps the same ID across versions, so changes can be compared version to version |
| `Version` rows are immutable snapshots | Projects deploy a fixed release that can never be edited in place |
| `DocumentLock` keeps the full lock / unlock history | Prevents parallel edits and shows how long a document has been checked out |
| `ApprovalTask` links a version to its reviewer and outcome | Enforces review before release and supports reviewer reporting |
| A document belongs to **either** a Product **or** a Platform | Modeled with two nullable foreign keys and an exclusive-or rule |
| `ProjectProductOptionSelection` / `ProjectPlatformOptionSelection` | Stores each project's configuration, so content can be filtered by condition |
| `Notification.related_entity_id` is not a foreign key | It can point to a Document, Version or Project, depending on `related_entity_type` |

The full requirements analysis, data dictionary and relational schema are in
[`docs/design-report.pdf`](docs/design-report.pdf).

## Queries

[`sql/03_queries.sql`](sql/03_queries.sql) answers 20 business questions, using multi-table joins, CTEs,
correlated subqueries and window functions (`ROW_NUMBER`, running counts for section numbering).

| # | Business question |
|---|---|
| 1 | Which products are currently active? |
| 2 | Which product or platform owns each document? |
| 3–4 | How many documents does each product have, and which have none? |
| 5 | What is the most recent version of every document? (window function) |
| 6 | Which rows were added between the first and the final version of a document? |
| 7 | What is a document's heading outline, with auto-computed section numbers (1, 1.1, 2…)? |
| 8 | How many steps in each version are testable actions? |
| 9 | Which documents are locked right now, by whom, and for how long? |
| 10 | Which users make the most edits? |
| 11 | What is each reviewer's approval and rejection rate? |
| 12 | What is the full change history of a document? |
| 13 | Does any author review their own version? |
| 14 | Who has unread notifications? |
| 15 | Which configuration values has no project ever selected? |
| 16 | What are the options and allowed values for each product? |
| 17 | Which documents does each client currently deploy? |
| 18 | Which projects run an older release than the latest approved one? |
| 19 | Where do ACME's and the client's test results disagree on the same step? |
| 20 | What is each project's Pass / Fail / N/A scorecard? |

Example: reviewer strictness report (query 11)

| reviewer | total_reviews | approved | rejected | rejection_rate_pct |
|---|---|---|---|---|
| Tom Green | 6 | 5 | 1 | 16.7 |
| Amit Kumar | 3 | 3 | 0 | 0.0 |

## How to run

Requires MySQL 8 or MariaDB 10.5+.

```bash
mysql -u root -p -e "CREATE DATABASE acme_simulators;"
mysql -u root -p acme_simulators < sql/01_schema.sql        # 21 tables with constraints
mysql -u root -p acme_simulators < sql/02_sample_data.sql   # ~310 rows of sample data
mysql -u root -p acme_simulators < sql/03_queries.sql       # 20 queries
```

## Repository structure

```
├── sql/
│   ├── 01_schema.sql         DDL: tables, keys, constraints
│   ├── 02_sample_data.sql    DML: sample data (fictional people and products)
│   └── 03_queries.sql        20 analytical queries
└── docs/
    ├── er-diagram.png        Crow's Foot ER diagram
    └── design-report.pdf     Requirements, data dictionary, relational schema
```

## About

Individual project for INSY 661 (Database and Distributed Systems for Analytics), Master of Management in
Analytics, McGill University, 2026. All data is fictional.

Author: Zijia Zhang · [LinkedIn](https://www.linkedin.com/in/zijia-zhang04/) · [Portfolio](https://zhangaiyou07.github.io)
