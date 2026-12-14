# Sample macOS App

This is a sample SwiftUI Mac app that your coding agent can build and run from any
environment, including Linux, using Limrun's remote Xcode and macOS instances.

## Setup

First, you need to get an API key from [Limrun Console](https://console.limrun.com).

```bash
export LIM_API_KEY=lim_....
```

Install `lim` CLI. Mac builds need `lim` 0.65.3 or later.

```bash
npm install --global lim
```

That's it! Now, make sure to recognize the skills stored in `.agents/skills` folder
so you know how to use the `lim` CLI to build Mac apps and drive macOS instances.

## Build and run

Create a macOS instance, attach it to an Xcode instance, and build. Every successful
`--sdk macosx` build installs the app on the Mac and launches it.

```bash
lim macos create --inactivity-timeout 30m
lim xcode create
lim xcode attach-macos
lim xcode build . --sdk macosx
```

`lim macos create` prints a console URL where you can watch and use the Mac.

## Drive the app

The window has a name field and a button. Click the field, type a name, and press Return:

```bash
lim macos screenshot screen.jpg
lim macos tap <x> <y>        # the name field, in screenshot pixels
lim macos type "Ada" --enter
lim macos app-log com.limrun.sample-macos --tail 50 | grep '\[sample\]'
```

The heading changes to `Hello, Ada!` and the app logs `[sample] greeted Ada`.

| Element | Identifier |
| --- | --- |
| Heading | `greeting` |
| Name field | `nameField` |
| Say hello button | `greetButton` |

## Local Builds

If you're on macOS with Xcode, you can build the app locally:

```bash
xcodebuild -project sample-macos-app.xcodeproj \
  -scheme sample-macos-app \
  -sdk macosx \
  -configuration Debug \
  -derivedDataPath build \
  build
```

The app is at `build/Build/Products/Debug/sample-macos-app.app`.

## Docs

See [Build a Mac app and run it on a macOS instance](https://docs.limrun.com/macos/build-mac-app)
in the Limrun docs.
