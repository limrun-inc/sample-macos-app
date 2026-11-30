# Sample macOS App

This is a native Mac app written in Swift and SwiftUI. It can be built and run from any
environment, such as Linux.

During development, you MUST use the `limrun-xcode` skill to build the app and
the `limrun-macos` skill to run and test it on a Limrun macOS instance using `lim` CLI.

- The bundle ID is `com.limrun.sample-macos`.
- Build with `lim xcode build . --sdk macosx`. Attach a macOS instance first with
  `lim xcode attach-macos <macos-instance-id>`, so each build installs and launches there.

```bash
npm install --global lim
```

## Cloud specific instructions

- Install `lim` CLI: `npm install --global lim`
- Always use `lim` CLI to replace xcodebuild and running the app on a local Mac.
- Refer to `.agents/skills/limrun-xcode/SKILL.md` for the build workflow and
  `.agents/skills/limrun-macos/SKILL.md` for driving the Mac.
