# Cocktail Advisor — iOS agent rules

Canonical project documentation: [backend docs](https://github.com/devilseye/CocktailAdvisorBackend/tree/develop/docs). Merge the matching documentation PR first. [Local guide](docs/README.md).

iOS is post-web-MVP. This approved technical bootstrap does not authorize product feature implementation. Do not implement features or invent API contracts/design before the corresponding approved stage. Native Swift 6 / SwiftUI, iOS 18+, Observation, structured concurrency, explicit dependency injection; avoid cross-platform runtimes and gratuitous dependencies. SwiftPM only for dependencies that have been justified and reviewed.

Shared REST/OpenAPI and Keycloak contract. Use a dedicated native public OIDC client with Authorization Code + PKCE, system browser and Keychain, never an embedded client secret or password flow. Do not persist credentials in plist, logs, preferences or SwiftData. Local cache is optional and server remains authoritative; enforce account isolation, purge private data on session changes, no offline writes without approval.

Each stage has a separate branch/PR, exact scope and SHA. Validate native simulator build, Swift Testing unit tests and XCTest UI tests; independent review, regressions and owner-approved release gates. No fake success, temporary QA branches or unnecessary CI runs. Never merge on behalf of owner unless explicitly authorized. Do not publish private interview data, customer data or credentials.
