# Changelog

## [1.0.0] — unreleased

### Added
- 60 Hz custom character replication over `UnreliableRemoteEvent` (22 B per player, batched)
- Adaptive client interpolation (ping + jitter aware), extrapolation for late packets, teleport snapping
- Server position history and lag-compensated `QueryBox` / `QueryRadius` (max 300 ms rewind)
- Bandwidth cap per client with distance tiers and priority scheduling
- Anti-teleport, packet rate limit, strict buffer validation
- HD Admin style console banner and GitHub update check (`version.json`)
- Testing build tools: H = Roblox default / Hitbox Plus, J = visible hitboxes, stats panel, attack log
- Punch tool example
