## Microsoft Edge Password Dumper
*A tool to dump MS Edge Password Manager credentials*

This is the Zig version of https://github.com/L1v1ng0ffTh3L4N/EdgeSavedPasswordsDumper

Build it with Zig 0.16; no other pre-requisites necessary. The `build.zig` has an explicit target set, so you will get an exe which you can directly copy over to your Windows host. Zig will cross compile it for you so you can build this on any host OS that Zig is supported on.

### What is it?

[Tom Jøran Sønstebyseter Rønning](https://x.com/L1v1ng0ffTh3L4N) posted on X about how MS Edge stores the Password Manager credentials in plaintext and wrote a PoC. 

What's interesting is that even if you delete a password from the Password Manager, it still remains in memory. The example.com and thinkgeek.com creds in the example below were deleted.

![Example output showing credential dump after deletion](docs/example.png)
### Building

Tested with Zig 0.16 against Microsoft Edge 148.0.3967.54 (Official build, 64-bit) on Windows 11 23H2 (build 22631). The `build.zig` hardcodes the target to `x86_64-windows-gnu`, so the same `zig build` command works from any host OS Zig supports.

```
zig build                 # debug build
zig build -Doptimize=ReleaseSafe   # recommended for actual use
```

The output binary lands in `zig-out/bin/zedge.exe`. Copy it to a Windows host and run from a command prompt. No installation, no dependencies, nothing to configure.
### Caveats

The byte pattern that locates credentials in memory is tied to the current Edge layout. It works on the build above; it may not work on future Edge versions if Microsoft changes how the password manager stores entries in the parent process heap. If `zedge.exe` runs cleanly but finds nothing, the layout has likely shifted and the scanner needs updating.

You also need to run it as the same user account that owns the Edge process — `OpenProcess` will fail with access denied otherwise. Running elevated helps if you're scanning Edge instances belonging to other users on the same machine.

