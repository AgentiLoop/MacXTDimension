# MacXTDimension

## License and attribution

**MacXT is based on Previous NeXT Emulator.** This package is part of the
MacXT project and is distributed under **GPL-2.0-or-later**; see [LICENSE](LICENSE).
Previous is by Andreas Grabher, Simon Schubiger, Gilles Fétis and its contributors.
See [Previous](https://previous.nextcommunity.net/) and its
[source](https://sourceforge.net/projects/previous/).

The separate M68K package retains its existing MIT license and is not relicensed.
Existing third-party copyright and license notices remain applicable.
No NeXT ROM or operating-system license is granted by this project.

The NeXTdimension NextBus graphics board for [MacXT](https://github.com/AgentiLoop/MacXT),
implemented in Swift. Public repository: [AgentiLoop/MacXTDimension](https://github.com/AgentiLoop/MacXTDimension).

The `NeXTdimension` library models board memory, control registers, RAMDAC wiring, the
ROM interface, slot interrupts, display output, and scheduling of the board's i860 XP
processor alongside the host. It supports the standard display and MacXT's larger screens.
No NeXT ROM or operating-system image is included.

## Requirements and checkout layout

Swift 6.0 or later and macOS 14 or later. Keep these repositories beside one another:

```text
GitHub/
  MacXTChips/
  MacXTHost/
  MacXTDimension/
  i860Xp/
```

Dependencies are local Swift packages:

- `../i860Xp`: the `i860Xp` processor library.
- `../MacXTChips`: `Bt463RAMDAC`.
- `../MacXTHost`: `GuestScreen`.

All three dependencies are standalone sibling repositories; no MacXT app checkout
is required. Keep the local checkout layout shown above.
MacXT's `MacXTMachine`, `MacXTPlus`, and `MacXTCore` packages use this sibling checkout.

## Build and test

From this directory:

```sh
swift build -c release
swift test -c release
```

Opt-in performance tests:

```sh
MACXT_ND_BENCHMARK=1 swift test -c release --filter Benchmark
```

The library product and import name remain `NeXTdimension`. Sources and tests are under
`NeXTdimension/Sources/NeXTdimension` and `NeXTdimension/Tests/NeXTdimensionTests`.

## Documentation and license

Behavior and evidence are recorded in [CLEANROOM_SPEC.md](NeXTdimension/CLEANROOM_SPEC.md).
The historical extraction records remain with the module; their baseline paths and hashes
refer to the earlier MacXT checkout, not this repository's current layout. The repository
starts with a fresh Git history; that does not change the source's provenance.

Copyright (c) 2026 AgentiLoop.ai, a Logos InkPen LLC company.
Distributed under the [GPL-2.0-or-later License](LICENSE). See [NOTICE.md](NeXTdimension/NOTICE.md)
for the implementation's provenance and limitations.
