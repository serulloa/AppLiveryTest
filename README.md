# AppLiveryTest — Technical Test (macOS)

> Menu-bar app that displays a movie list sourced from the TMDB API.

##  Important clarifications

### Navigation

I went with state-driven navigation based on an `enum` managed through an `ObservableObject` with `@Published` properties, switching between the list screen, the detail screen and the favorites screen.

This is a deliberate choice: with only three screens, introducing a full Coordinator/Router would be over-engineering. I'm aware that the proper pattern to centralize and scale navigation is a Coordinator/Router, and that's what I'd apply in a larger app; here I preferred to keep the solution simple and proportionate to the scope of the test. (On top of that, `NavigationStack`/`NavigationSplitView` require macOS 13+, so they wouldn't be an option with the macOS 12 target either.)

### API key handling (`Secrets.xcconfig`)

The TMDB key is injected via a `Secrets.xcconfig` file (not versioned) to keep it out of source control and out of the source code.

This is **not** a valid solution for a real production app: `.xcconfig` values end up compiled into the app bundle and anyone can extract them by inspecting the `.app`. In a real product the right approach is to route requests through your own backend. Here `Secrets.xcconfig` serves the single purpose of not exposing the key in the repository.

### Unit tests

The included tests do **not** cover the entire codebase. They are a representative sample of how I'd approach testing (structure, mocks, relevant cases), not a complete suite. In a final product, coverage should be as high and as meaningful as possible.

### Uninstalling the app

The application requires sudo permission to remove the app or the LaunchAgent.

### Search bar

The search bar is only a local filter over the list already loaded in memory. The ideal approach would be to use TMDB's `/search/movie` endpoint, which accepts a `query` and delegates the search to the server.

### Actors

I'm aware that one of the test requirements was the use of actors, and I limited myself to using MainActor only, since I didn't find a suitable place to implement a custom one.

The feature where I think it could fit best is Favorites, but I believe it would have been over-engineering: the only thread that modifies Favorites data is the main one.

### AI usage

For this test, I used AI mainly as a research tool, the same way I'd use Stack Overflow, SwiftLee and similar resources. My macOS experience is limited, so the platform-specific parts are the ones I had to research the most.