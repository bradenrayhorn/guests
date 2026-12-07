---
name: kotlin-tests
description: Guidance for writing Kotlin tests. Use when writing tests in a Kotlin project.
disable-model-invocation: true
---

# Guidance

## Cleanup

Add as many tests as you need to help validate changes, but once validation is complete and BEFORE final handoff to the user:
1) remove any tests are overly verbose, complex, or have little long term value to the project
2) remove tests that are really just testing basic language or framework functionality
3) review new or updated tests and ensure test name matches what the test does (use subagent if available)

