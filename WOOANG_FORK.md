# Wooang fork notes

This fork exists only to expose user-facing navigation requests from
`youtube_player_iframe` to the Wooang Flutter app.

- Upstream repository: <https://github.com/sarbagyastha/youtube_player_flutter>
- Upstream base: `3536c81b05769c637156d25c9271709d376dfa1e`
- Upstream package version: `youtube_player_iframe` 6.0.2
- Wooang change: add an optional `YoutubeNavigationHandler` callback and the
  request/action value types it receives.
- Compatibility: when the callback is absent or returns `false`, the package
  keeps the upstream navigation behavior.
- Boundary: internal player/bootstrap requests are not surfaced to the
  callback; only URL patterns that upstream already treats as player actions
  are exposed.
