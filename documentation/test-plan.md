# Test plan

| Profile | Threads | Ramp (s) | Loops | Plan |
|---|---:|---:|---:|---|
| Smoke | 2 | 2 | 1 | `test-plans/smoke-test.jmx` |
| Load | 50 | 120 | 10 | `test-plans/load-test.jmx` |
| Stress | 100 | 180 | 10 | `test-plans/stress-test.jmx` |
| Spike | 100 | 5 | 5 | `test-plans/spike-test.jmx` |
| Endurance | 25 | 60 | 120 | `test-plans/endurance-test.jmx` |

Each workload plan calls product list, search, product details, and simulated cart creation once per loop. These values are examples, not recommended safe limits for the shared public API. JMeter properties may override variables, e.g. `-Jusers=5 -Jramp_time=10 -Jloops=2`.
