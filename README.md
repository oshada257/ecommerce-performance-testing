# E-Commerce Performance Testing

A practical API performance-testing project built with **Apache JMeter 5.6.3**. This repository contains JMeter test plans, API scenarios, CSV test data, PowerShell execution scripts, documentation, and a performance test report.

> **Test target:** [DummyJSON](https://dummyjson.com), a shared public demo API. The results are not a benchmark of a production e-commerce platform.

## Project Objectives

- Practice API performance testing with Apache JMeter.
- Create smoke, load, stress, spike, and endurance test plans.
- Validate API responses and analyze response-time and error metrics.
- Use CSV files for data-driven testing.
- Automate test execution and report generation with PowerShell.
- Document findings, limitations, and recommendations.

## Technology Stack

| Tool | Purpose |
|---|---|
| Apache JMeter 5.6.3 | API performance testing |
| PowerShell | Test execution and report scripts |
| CSV | Test data and result summaries |
| Git & GitHub | Version control |
| DummyJSON API | Public demo API test target |

## Project Structure

```text
ecommerce-performance-testing/
├── config/                 # Environment and user properties
├── documentation/          # Test strategy, plan, scenarios, analysis
├── reports/                # PDF report and performance summary CSV
├── scripts/                # PowerShell execution and report scripts
├── test-data/              # CSV test data
├── test-fragments/         # Reusable JMeter fragments
├── test-plans/             # Smoke, load, stress, spike, endurance
├── test-scenarios/         # Individual API test scenarios
├── Test Plan.jmx
└── README.md
```

## Test Coverage

### Performance Test Types

| Test | Purpose |
|---|---|
| Smoke | Check that the basic API flow works |
| Load | Observe behavior under a defined user load |
| Stress | Explore behavior under increased load |
| Spike | Observe behavior after a rapid increase in load |
| Endurance | Observe behavior during a longer-running test |

### API Scenarios

- User login
- Product browsing
- Product search
- Product details
- Shopping cart
- Checkout flow simulation

**Important:** DummyJSON provides simulated cart behavior and does not provide a real checkout/payment transaction in this project. Cart writes may not persist.

## Running the Tests

1. Install Java and Apache JMeter 5.6.3.
2. Clone this repository.
3. Open PowerShell in the project root.
4. Set `JMETER_HOME` if JMeter is not available on your PATH.
5. Run the required script:

```powershell
.\scripts\run-smoke-test.ps1
.\scripts\run-load-test.ps1
.\scripts\run-stress-test.ps1
.\scripts\run-spike-test.ps1
.\scripts\run-endurance-test.ps1
```

The scripts save JMeter results under the `results/` directory. Review each script and the configuration files before execution to understand its thread-group settings and output path.

You can also run a test plan directly with JMeter:

```powershell
jmeter -n -t "test-plans/smoke-test.jmx" -q "config/environment.properties" -q "config/user.properties" -l "results/smoke/results.jtl"
```

If JMeter is not on PATH, use its full executable path or configure `JMETER_HOME`.

## Observed Test Results

The recorded execution summary contains these results:

| Test | Samples | Errors | Error Rate | Average Response Time |
|---|---:|---:|---:|---:|
| Smoke | 8 | 0 | 0.00% | 555 ms |
| Load | 2,000 | 335 | 16.75% | 351.56 ms |
| Stress | 4,000 | 397 | 9.93% | 369.39 ms |
| Spike | 2,000 | 239 | 11.95% | 1,152.06 ms |
| Endurance | 12,000 | 1,886 | 15.72% | 353.62 ms |
| **Total** | **20,008** | **2,857** | **14.28%** | — |

### Key Observations

- Failed requests in the recorded load, stress, spike, and endurance runs were reported as **HTTP 429 – Too Many Requests**, consistent with rate limiting by the public demo API.
- The spike run recorded a maximum response time of 27.729 seconds.
- These observations may be affected by public API rate limits, network conditions, and other external factors. They do not establish the capacity or performance of a production system.

Avoid high-volume or prolonged tests against public services unless explicitly authorized. Run high-load testing only against systems you own or have permission to test.

## JMeter Dashboard Screenshots

The following screenshots are captured from the Apache JMeter HTML Dashboard generated from the recorded load-test results.

### Dashboard Overview

![JMeter dashboard overview](screenshots/dashboard-overview.png)

### Statistics

![JMeter statistics table](screenshots/Statistics.png)

### Response Times Over Time

![JMeter response times over time](screenshots/Response%20Times%20Over%20Time.png)

### Response Time Percentiles

![JMeter response time percentiles](screenshots/Response%20Time%20Percentiles.png)

### Active Threads Over Time

![JMeter active threads over time](screenshots/Active%20Threads%20Over%20Time.png)

## Performance Charts

The following charts visualize the recorded JMeter results summarized above:

### Average Response Time

![Average response time by test](reports/charts/average-response-time.svg)

### Error Rate

![Error rate by test](reports/charts/error-rate.svg)

These charts are based on the recorded summary values in this repository. They are not screenshots from the JMeter HTML Dashboard.

## Report & Documentation

- [Performance Test Report (PDF)](reports/ecommerce_performance_test_report.pdf)
- [Performance Summary (CSV)](reports/performance-summary.csv)
- [Test Strategy](documentation/test-strategy.md)
- [Test Plan](documentation/test-plan.md)
- [Test Scenarios](documentation/test-scenarios.md)
- [Performance Analysis](documentation/performance-analysis.md)
- [Defect Notes](documentation/defects.md)

## Notes & Limitations

- DummyJSON is a shared public demo API, not an application or server owned by this project.
- HTTP 429 responses indicate that requests were rate-limited during the recorded runs; they do not establish a production capacity limit.
- Checkout is represented as a simulated cart operation only. No real order, payment, or purchase is performed.
- Test results can vary with network conditions and the availability and behavior of the external API.

## Author

**Oshada Kaushalya**

GitHub: [@oshada257](https://github.com/oshada257)

---

*Created as a hands-on learning project to develop API performance-testing skills.*
