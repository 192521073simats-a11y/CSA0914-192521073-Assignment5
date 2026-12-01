# Assignment 5 – CO5: Data Persistence Engineering

**Student:** A. Cassandra Maya Neelali  
**Register No.:** 192521073  
**Course:** Programming in Java (CSA09)  
**Java:** 21

This assignment has a complete Java source bundle and PDF report prepared for download from the chat response. The repository contains this README, local test results, and the MySQL schema.

## Topics implemented in the source bundle
- Task01_FileStore — pipe-delimited bus-pass storage, add/find/list by route
- Task02_BufferedIO — buffered and unbuffered line counter
- Task03_DAO — generic CRUD interface and JDBC StudentDao
- Task04_Serialization — Hostel → Room → Resident serializable object graph
- Task05_Transactions — transfer transaction and SQL-injection demonstration
- Task06_Performance — file-scan lookup benchmark
- Task07_Adversarial — malformed-data and injection demonstration
- Task08_JDBC — batch loader, insert benchmark, metadata report

## Compile (Java 21)
From the source bundle project root:
```bash
javac -d . Task01_FileStore/*.java Task02_BufferedIO/*.java Task03_DAO/*.java Task04_Serialization/*.java Task05_Transactions/*.java Task06_Performance/*.java Task07_Adversarial/*.java Task08_JDBC/*.java
```

## MySQL-dependent tests
Install MySQL Connector/J, set DB_URL/DB_USER/DB_PASSWORD, run Task08_JDBC/schema.sql, then run PassLoader, JdbcBenchmark or DatabaseMetadataDemo. Database measurements are not fabricated; run them on your own MySQL instance.

## Complexity
- File scan search: O(n) per query; q queries O(qn), O(1) auxiliary space.
- HashMap indexing: O(n) load and average O(1) lookup; q queries O(n+q), O(n) extra memory.
- Buffered line counting: O(N) time with fixed-size buffer memory.
- JDBC batches reduce round trips; insert work remains O(n).

The local test measurements and design decisions are in Assignment5_Results.md. The complete code bundle and report are downloadable from the chat response.