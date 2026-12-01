# Assignment 5 – CO5 Results and Engineering Decisions

## File-store tests
- Valid pass ID P1003 was found.
- Malformed P1002 row was skipped and returned null.
- Route 5 list returned two valid records.
- Damaged data was skipped without stopping later records.

## Serialization
Serialized and read back the Hostel → Room → Resident graph. Sample result: `Campus Hostel; rooms=1; residents=1`. Resident password and live connection are transient.

## SQL-injection demonstration
The example string-concatenated login query shows how crafted input can change the SQL predicate. The safe login method binds values using PreparedStatement. This is an illustrative query-string output; actual database login tests require the local MySQL setup.

## Pass-search timing (100 scans per data size; single local run)
| Records | Time (ms) |
|---:|---:|
| 1,000 | 211 |
| 10,000 | 544 |
| 50,000 | 1,160 |
| 100,000 | 2,279 |

## Line-count timing
- 1 MiB: 40,960 lines; unbuffered 583 ms; buffered 41 ms; same count.
- 10 MiB: 389,120 lines; buffered 117 ms.
- 50 MiB: 1,945,600 lines; buffered 249 ms.
The 10/50 MiB unbuffered byte-by-byte comparison was skipped because it is extremely slow; repeat locally for a full comparison. These are single-run measurements, not universal performance figures.

## Engineering decision
Use a shared indexed relational database for multi-campus scale. Use PreparedStatement and transactions for correctness, batch loading for large imports, validation with a reject report, and metadata inspection. Text files are suitable for simple local persistence; Java serialization is not a good multi-user database substitute.
