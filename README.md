# mod-sdk

[![CI][ci]](https://github.com/dstmodders/mod-sdk/actions/workflows/ci.yml?query=branch%3Amain)
[![CD][cd]](https://github.com/dstmodders/mod-sdk/actions/workflows/cd.yml?query=branch%3Amain)
[![Codecov][codecov]](https://codecov.io/gh/dstmodders/mod-sdk/branch/main)

## Overview

SDK for making [Don't Starve Together] mods.

- [Why?](#why)
- [Quick Start](#quick-start)
- [Examples](#examples)
- [Documentation](#documentation)

## Why?

The story is always the same...

As I was making a few mods for the game, the amount of code that could be reused
has kept growing. The maintenance cost has increased, and the feeling of writing
the same solutions has popped into my head more frequently. So, I've made a
separate repository to store all the existing solutions and wrap it in an SDK.

I don't know what final form this project ends up with. At this stage I have no
aim in covering everything and just planning to extend it based on my own needs.
However, even though I don't think that this project will be useful to anyone
else, you can open an issue or a pull request to extend it. I appreciate any
contributions!

### Pros

- **Blameability:** you can always blame this project instead of your own code
- **Modularity:** use only what you need
- **Reusability:** write less and stop "reinventing the wheel"
- **Stability:** no one seems insane enough to write tests for mods

### Cons

- **Bloatedness:** your solution can end up much smaller

## Quick Start

First, this project is still in active development, so I can't guarantee
anything at this stage. But if you are one of those who enjoys living on the
verge and has decided to try it out, then it could be done in 3 steps:

**Step 1/3**. Clone it into your unique mod subdirectory:

```shell script
git submodule add https://github.com/dstmodders/mod-sdk \
  scripts/<your subdirectory>/sdk --name sdk
```

**Step 2/3**. Require and load it is your `modmain.lua`:

```lua
local SDK = require("<your subdirectory>/sdk/sdk/sdk").Load(env, "<your subdirectory>/sdk")
package.loaded["<your modname>/sdk_instance"] = SDK
```

**Step 3/3**. Start using it directly in your `modmain.lua` or in any other file
by requiring it:

```lua
local SDK = require "<your modname>/sdk_instance"
dumptable(SDK.Entity.GetTags(ThePlayer))
```

To learn more, explore the [usage].

## Features

> [!NOTE]
> Not all features are covered yet.

The whole SDK comprises modules and submodules with different functionality:

- [Debug](readme/02-features.md#debug)
- [Debug Upvalue](readme/02-features.md#debug-upvalue)
- [MiniMap](readme/02-features.md#minimap)
- [Persistent Data](readme/02-features.md#persistent-data)
- [Player](readme/02-features.md#player)
- [Remote](readme/02-features.md#remote)
- [World](readme/02-features.md#world)

## Examples

> [!NOTE]
> The mentioned mods are currently in the process of migration to SDK. Check out
> their `sdk` branches first.

The best way to see if this project is worth it, check out my following mods
which use this SDK:

- [Auto Join]
- [Dev Tools]
- [Keep Following]

Or you could explore the [documentation] as some functions may have usage
examples.

## Documentation

The [LDoc] documentation generator has been used for generating documentation,
and the most recent version can be found here:
https://docs.dstmodders.com/sdk/

- [Usage]
- [Features]

## License

Released under the [MIT License](https://opensource.org/licenses/MIT).

[auto join]: https://github.com/dstmodders/mod-auto-join
[cd]: https://img.shields.io/github/actions/workflow/status/dstmodders/mod-sdk/cd.yml?branch=main&label=cd&logo=github
[ci]: https://img.shields.io/github/actions/workflow/status/dstmodders/mod-sdk/ci.yml?branch=main&label=ci&logo=github
[codecov]: https://img.shields.io/codecov/c/github/dstmodders/mod-sdk/main?logo=codecov&label=codecov
[dev tools]: https://github.com/dstmodders/mod-dev-tools
[documentation]: https://docs.dstmodders.com/sdk/
[don't starve together]: https://www.klei.com/games/dont-starve-together
[features]: readme/02-features.md
[keep following]: https://github.com/dstmodders/mod-keep-following
[ldoc]: https://stevedonovan.github.io/ldoc/
[usage]: readme/01-usage.md
