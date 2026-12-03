# DummyJSON ecommerce performance tests

JMeter 5.6.3 suite for the public DummyJSON demo API. It is shared demonstration infrastructure, not a production performance target.

## Run

Use PowerShell: `./scripts/run-smoke-test.ps1` (also load, stress, spike, endurance). Set `$env:JMETER_HOME` if JMeter is not on PATH. Individual plans can be run with `jmeter -n -t 'test-plans/smoke-test.jmx' -q config/environment.properties -q config/user.properties -l results/smoke/results.jtl`.

`Test Plan.jmx` duplicates the smoke plan. Each scenario JMX is standalone. `test-fragments` contains GUI-copyable Test Fragments and is not automatically imported into plans.

DummyJSON supplies auth, product read/search/detail, and simulated cart endpoints. It has no checkout API; checkout is represented by `/carts/add`, with no payment/order claim. Cart writes may not persist.
