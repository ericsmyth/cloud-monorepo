## The problem

AI applications are only as good as the data behind them. Documents arrive in different formats, change without notice, and sometimes arrive broken. If a bad batch reaches the search index, answers get worse and it's hard to tell why.

## The planned approach

An Airflow DAG will take documents from raw files to searchable data:

1. **Ingest** new and changed documents into S3.
2. **Check** them, and set aside anything that fails.
3. **Chunk** the text into passages.
4. **Embed** each passage so it can be searched by meaning.
5. **Publish** the results only after every earlier step succeeds.

Athena will query the output, so data quality can be checked with plain SQL.

## What the demo will show

You'll be able to step through a pipeline run, including a failure and its recovery. The demo will run on sample data in the browser, so no live Airflow environment sits behind it. The DAG code will be in the repository to read.

## Open questions

- How should a run recover when only some documents fail?
- When a document changes, what is the least work needed to update it?
- Which checks should stop a run, and which should only warn?
