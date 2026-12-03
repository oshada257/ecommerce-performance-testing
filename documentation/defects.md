# Defects and limitations

- DummyJSON does not expose checkout/payment endpoints; checkout scenario is a cart-add proxy.
- Cart write APIs are simulated and should not be interpreted as durable state changes.
- Sample credentials and data are public demonstration values.
- Plans assert HTTP status only; response schema/business validation is not included.
- Shared public service behavior and rate limits can make high-load results unstable.
