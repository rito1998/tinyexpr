# tinyexpr

Zig build for [https://github.com/codeplea/tinyexpr](https://github.com/codeplea/tinyexpr).

## Use in your Zig project

```sh
zig fetch --save git+https://github.com/rito1998/tinyexpr
```

In your `build.zig` add it as an import:

```zig
exe.root_module.addImport("tinyexpr", b.dependency("tinyexpr", .{}).module("tinyexpr"));
```

Then in `main.zig` for example:

```zig
const std = @import("std");
const tinyexpr = @import("tinyexpr");

pub fn main() !void {
    const expr = "1 + 2 * 3";
    var err: i32 = 0;
    const res = tinyexpr.te_interp(expr, &err);
    std.debug.print("{s} = {d} (err = {d})\n", .{ expr, res, err });
    // prints: 1 + 2 * 3 = 7 (err = 0)
}
```

## Build and run examples

The library comes with a few executables, these can be built and ran easily with zig build:

```sh
zig build run-benchmark
zig build run-example
zig build run-example2 -- "1 + 2" # takes pass-through args
zig build run-example3
zig build run-repl
zig build run-smoke
```

## Licence

This project is licensed under the zlib License. See the [LICENSE](LICENSE) file for details.
