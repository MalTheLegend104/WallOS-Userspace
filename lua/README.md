# WallOS Lua Port

The source code goes largely unmodified, with the only modifications being to the makefiles, `luaconf.h`, and one single change to remove `signal()` calls in `lua.c`.

## Building & Installing

The included `build-lua.sh` script will handle pulling the source, patching, building, and installing.

The specific version must be passed to the script, and should match one of the subdirectories.

> This script does assume that the install goes to `/wallos/sysroot/`. If this needs to be different, change the `prefix=` near the top of the file.

## Generating Patches

> This is mostly just a note for my future self.

1. Set up a git repo, and commit everything as initial commit, on the unchanged original source code.
   - `git init -q && git add -A && git commit -qm "lua <version>"`
2. Make needed modifications, can likely reuse old patches.
3. Make one commit per wanted patch.
4. Have git autogenerate the diffs.
   - `git format-patch -o patches/ HEAD~<number_of_commits>`
5. Copy the patches to the appropriate folder here.

## License

All patches provided in `patch/` are licensed under Lua's MIT license.
The provided `build-lua.sh` is also licensed under MIT.
