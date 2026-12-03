# Test scenarios

| Scenario | Endpoint | Expected behavior |
|---|---|---|
| Login | `POST /auth/login` | HTTP 200 for sample user |
| Product listing | `GET /products` | HTTP 200 product collection |
| Product search | `GET /products/search?q=...` | HTTP 200 search response, CSV terms |
| Product details | `GET /products/{id}` | HTTP 200, CSV product IDs |
| Shopping cart | `POST /carts/add` | HTTP 200 simulated cart response |
| Checkout | `POST /carts/add` | Cart request proxy only; no checkout/payment occurs |

Assertions currently validate HTTP 200. No assertion claims that simulated writes persisted. Login response token is not correlated because the selected public product/cart endpoints do not require it.
