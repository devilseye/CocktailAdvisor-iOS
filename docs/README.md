# iOS engineering notes

The approved project-wide requirements, architecture, agents, roadmap and release gates live in [CocktailAdvisorBackend/docs](https://github.com/devilseye/CocktailAdvisorBackend/tree/develop/docs). This repository adds platform-specific decisions only.

- Swift 6.4 (Swift 6 language mode), Xcode 27.3 baseline; iOS deployment target 18.0. Use a real installed simulator; validate the minimum supported OS before a release, not just the newer CI runtime.
- SwiftUI + Observation, NavigationStack when there are actual screens; feature-first presentation with lightweight Domain/Data boundaries and constructor injection. No speculative architecture frameworks.
- Swift concurrency: UI state on MainActor, async/await and actors for shared concurrent state as needed.
- REST/OpenAPI: adopt Apple's Swift OpenAPI Generator, runtime and URLSession transport once approved backend OpenAPI exists. Keep server validation authoritative.
- Keycloak: AppAuth-iOS (or a reviewed standards-compliant equivalent), OIDC Authorization Code + PKCE, system authentication browser, Keychain, separate iOS public client. No live authentication in this bootstrap.
- SwiftData only if a local read cache is required; keys scoped to user/visibility and clear on sign-out; no offline mutation until agreed.
- Swift Testing unit tests and XCTest/XCUITest; CI builds and launches on a real simulator, no signing keys or external services. No UIKit bridge unless justified.
- Russian initially; String Catalogs for user-facing strings, accessibility IDs stable, Dynamic Type and VoiceOver; visual design is subject to later approval.

## Structure
- `CocktailAdvisor/App`: app entry, composition root.
- `CocktailAdvisor/Core`: typed configuration.
- `CocktailAdvisor/Domain`: contracts/value types for UI-independent logic.
- `CocktailAdvisor/Data`: concrete adapters.
- `CocktailAdvisor/Features/Launch`: technical launch screen and view model.
- `CocktailAdvisor/Resources`: strings and later approved assets.
- `Config`: build configurations, no secrets.
- `CocktailAdvisorTests`, `CocktailAdvisorUITests`: native tests.

Only launch status and configuration validation are implemented. Catalog, bar, recipe editor, moderation, network, auth, persistence, branding and release signing are deferred. API environment URL is unset by default. No invented business API.

References: [Apple Xcode requirements](https://developer.apple.com/xcode/system-requirements/), [Observation](https://developer.apple.com/documentation/observation), [Swift Testing](https://developer.apple.com/documentation/testing), [Swift OpenAPI Generator](https://github.com/apple/swift-openapi-generator), [AppAuth-iOS](https://github.com/openid/AppAuth-iOS), [SwiftData](https://developer.apple.com/documentation/swiftdata).
