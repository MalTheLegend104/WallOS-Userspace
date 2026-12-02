# WallOS Userspace Utilities

This repo contains several WallOS userspace utilities, including patches for some software that allow it to be ported to WallOS.
All software included in this repository is intended to run in userspace, outside of the WallOS kernel.

Each utility or program has its own dedicated directory containing its source code, patches, and any other relevant files.

## Utilities

Each utility or program has its own dedicated directory and is documented with the following information:

- Description: A brief explanation of the program and why it is included in WallOS.
- Original source: Where the original software can be obtained.
- Patch type: The type and extent of modifications made to port the software to WallOS.
- License: The license under which the software is distributed.

> Patch Types are described below this table.

| Name | Description                   | Original Source                         | Patch Type | License |
| ---- | ----------------------------- | --------------------------------------- | ---------- | ------- |
| Lua  | Used for userspace scripting. | [lua.org ftp](https://www.lua.org/ftp/) | Patch      | MIT     |

### Patch Types

| Patch Type | Description                                                                                                                                                                       |
| ---------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Patch      | Minor modifications to the original source code. Changes are provided as patch files that can be applied to the original source.                                                  |
| Rewrite    | Significant modifications to the original source code. The repository contains the complete modified source rather than a collection of individual patches.                       |
| Wrapper    | A compatibility layer or wrapper is provided to adapt the original program to the WallOS environment without requiring significant changes to its source code.                    |
| Port       | The original source code has been adapted to WallOS, potentially requiring changes across multiple parts of the program, but still largely retaining its original implementation. |
| Native     | The program was written specifically for WallOS and does not originate from an existing external project.                                                                         |
| Unmodified | The original program works on WallOS without requiring any modifications to its source code, possibly with configuration changes.                                                 |

### Build Systems & Installation

Projects (will likely) use a variety of build systems.
Each project root will contain instructions for how to build them.

> There may eventually be a top level makefile or similar to allow building/installing the whole collection at once.

## Licenses

Original code written for WallOS (including Native programs and Wrapper compatibility layers) is licensed under the [Apache License 2.0](LICENSE), unless a file or directory states otherwise.

Third-party software keeps its original license.
This includes any modifications made to that software for WallOS, such as patch files, rewritten source, and ported code.
Those changes are distributed under the same license as the project they modify, not Apache 2.0.

Each utility's directory contains a `LICENSE` file for that project.
If a file has no license header, the license of the directory it is in applies.
The "License" column in the table above lists the license that applies to each utility.
