# Test strategy

## Goal
Exercise representative read and simulated write endpoints on DummyJSON through JMeter 5.6.3. Use the suite to check plan wiring and observe demo-service behavior, not to establish a production capacity target.

## Scope
- Authentication: `POST /auth/login` with published demo credentials.
- Product browsing/search/details: `GET /products`, `/products/search`, `/products/{id}`.
- Cart and checkout proxy: `POST /carts/add`. DummyJSON has no checkout or payment service.

## Workload approach
Smoke establishes endpoint availability with two virtual users. Load/stress/spike/endurance profiles are illustrative and deliberately configurable by editing test-plans or JMeter properties. Apply these profiles only when service-owner permission and target constraints are known; public demo endpoints may throttle or change.

## Measurements
Capture response time, throughput, error rate, and response codes in JTL. JMeter HTML reports summarize latency percentiles and throughput. Do not compare results across runs without recording date, network, JMeter version, profile, and target behavior.
