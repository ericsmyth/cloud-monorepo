## The problem

Standard retrieval finds passages that look similar to a question. It struggles when the answer depends on how things connect, such as which services rely on a system owned by a particular team.

## The planned approach

Documents will become a knowledge graph of entities and the relationships between them. Answering a question will then combine two steps:

1. **Retrieve** the passages closest in meaning to the question.
2. **Traverse** the graph from the entities in those passages to find connected facts.

Amazon Neptune is the planned graph database, with LangSmith tracing each answer. The source documents will come from the [AI data pipeline](/projects/ai-data-pipeline/).

## What the demo will show

You'll be able to click through a graph and see which path produced an answer. The demo will run on sample data in the browser, so no live Neptune cluster sits behind it. The infrastructure code will be in the repository to read.

## Open questions

- Which questions does a graph answer better than standard retrieval?
- How should duplicate entities be found and merged?
- How far should a traversal go before it adds more noise than signal?
