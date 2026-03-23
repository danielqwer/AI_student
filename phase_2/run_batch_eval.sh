#!/bin/bash
source "$(dirname "$0")/config.sh"

export GEMINI_API_KEY="$GEMINI_API_KEY"
export MAX_CONCURRENT=4
export NUM_RUNS=1
export TEST_TAG="batch_eval_01"

export PATH="$CONDA_ENV_PATH/bin:$PATH"

cd "$PROJECT_DIR"
"$CONDA_ENV_PATH/bin/python" batch_audit_processor.py
