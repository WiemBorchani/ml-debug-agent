#!/bin/bash

REPO_NAME="ml-debug-agent"

gh repo create $REPO_NAME --public --confirm
cd $REPO_NAME || exit

mkdir -p data/{logs,configs,failures}
mkdir -p ingestion rag diagnosis eval api

touch ingestion/{parse_logs.py,parse_configs.py}
touch rag/{chunking.py,embeddings.py,retriever.py}
touch diagnosis/{prompt.py,single_agent.py}
touch eval/{test_cases.json,retrieval_eval.py}
touch api/app.py README.md requirements.txt

git init
git add .
git commit -m "Initial project scaffold"
git branch -M main
git push -u origin main

