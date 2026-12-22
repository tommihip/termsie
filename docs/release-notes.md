Termsie 0.9.2 — universal, signed with a Developer ID and notarised by Apple.

## What's fixed

- **Terminals can no longer be dragged out of reach.** A terminal could be dropped with its top
  bar above the visible area, or outside the window entirely, and only resizing the window brought
  it back. Its top bar now always stays where you can grab it. You can still park a terminal
  partly off the sides or the bottom.
- **The window's title bar is solid again.** On recent macOS versions it had turned see-through,
  with stray shadows and outlines, and terminals could be drawn over it. The blur behind the
  terminals and the sidebar is unchanged.
- **Rolled-up terminals stay rolled up when dragged**, instead of stretching.

**Install:** download the `.dmg` below and drag Termsie to your Applications folder, or

```bash
brew install --cask tommihip/tap/termsie
```

Requires macOS 14 Sonoma or later. Runs on Apple silicon and Intel.

## What Termsie is

One window for everything you're running. Floating terminals you can drag, resize
and overlap, a sidebar that shows a live thumbnail of each one and what it is doing,
and an environment tag that colours a terminal so production is never mistaken for
local. Saved terminals, workspaces, per-terminal command history without touching
your dotfiles, and native Swift/AppKit rendering through Metal.

Full feature list and the reasoning behind the more interesting parts are in the
[README](https://github.com/tommihip/termsie#readme), and there is a website at
[termsie.com](https://termsie.com).

## Status

Termsie is young. It is used daily by its author, but it has not been through many
hands yet, so expect rough edges and possible breaking changes to the config format
before 1.0. Bug reports with a crash log or the steps that produced the problem are
extremely welcome.
