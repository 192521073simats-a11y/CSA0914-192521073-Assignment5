# Assignment 5 – CO5: Data Persistence Engineering

**Student:** A. Cassandra Maya Neelali  
**Register No.:** 192521073  
**Course:** Programming in Java (CSA09)  
**Java:** 21

This project implements the assignment's file storage, buffered I/O, DAO pattern, serialization, transaction safety, malformed input tests, performance benchmarks, and JDBC import/metadata tasks.

## Folders
- Task01_FileStore — pipe-delimited bus-pass storage, add/find/list by route
- Task02_BufferedIO — unbuffered/buffered line counter
- Task03_DAO — generic CRUD interface and JDBC StudentDao
- Task04_Serialization — Hostel → Room → Resident serializable object graph
- Task05_Transactions — transaction transfer pseudocode implementation and SQL injection illustration
- Task06_Performance — file-scan lookup scaling test
- Task07_Adversarial — corrupt-row and injection demonstration
- Task08_JDBC — schema, batch loader, JDBC insert benchmark, metadata report

## Compile
Run from this repo root with Java 21:
```bash
javac -d . Task01_FileStore/*.java Task02_BufferedIO/*.java Task03_DAO/*.java Task04_Serialization/*.java Task05_Transactions/*.java Task06_Performance/*.java Task07_Adversarial/*.java Task08_JDBC/*.java
```

## Execute local demos
```bash
java -cp . PassStore
java -cp . LineCounter inputs/passes.csv
java -cp . SerializationDemo
java -cp . TransactionSafetyDemo
java -cp . PassSearchBenchmark
java -cp . AdversarialDemo
```

For MySQL tasks, install MySQL Connector/J, set DB_URL/DB_USER/DB_PASSWORD, run Task08_JDBC/schema.sql, and then run PassLoader, JdbcBenchmark or DatabaseMetadataDemo. MySQL measurements need to be run on a local database; no results are fabricated.

## Complexity
- File scan search: O(n) per query, O(1) extra space; q queries: O(qn).
- HashMap indexing: O(n) load, average O(1) lookup; O(n) extra memory, q queries O(n+q).
- Line counting: O(N) time; buffering uses fixed-size extra memory and reduces read-call overhead.
- JDBC batches reduce round trips; the overall insert work remains O(n).

The full assignment report, code appendix, test outputs and performance observations are available in the downloadable PDF/ZIP attached in the chat response.