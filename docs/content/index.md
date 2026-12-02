---
comments: true
icon: lucide/house
description: Home Page
---

# Home
![
	Showcase of the awabbres included in the official Jujutsu package.
	The showcased sub-command is `rebase`.
	The command starts with a raw abbreviation of the *Base Command* `j` awabbreviating into `jj`.
	Next, the following tokens are typed and are expanded in the following order:
	the short flag `-R` expands to `--repository=` (before the value: `/etc/nixos/`).
	`rebase` remains as-is, unabbreviated.
	Similarly, the short flag with a value: `-r@` expands to the long flag `--revisions=@`.
	Lastly, the short flag `-o` expands into the long variant: `--onto=` (before the value: `@--`).
](https://github.com/user-attachments/assets/e0ce20db-37ce-400e-aaba-d2983aa8c5ac)
<!-- While the following information can be better visually parsed with the use of `→`, the whole purpose of alt text is conveying information of the GIF for the visually-impaired readers.
---- As per the [Google Documentation Style Guide](https://developers.google.com/style/accessibility#general-dos-and-donts), the information should convey the full meaning without any use of “puntuation marks” (the Right Arrow symbol)
-->

A Fish federated abstraction to create and distribute context-aware abbreviations (awabbres)—ones made to cleanly integrate into existing command-line workflows.

## Purpose
This is a 3rd-party solution to the problems likewise faced by the developer:  
[Discussion](https://github.com/fish-shell/fish-shell/discussions/11682 "Discussion in the official Fish repository"){ data-preview .md-button .md-button--primary }
[Issue](https://github.com/fish-shell/fish-shell/issues/11944 "Issue in the official Fish repository"){ data-preview .md-button }

!!! note "Prerequisite knowledge"
    You don't need any experience with the Fish shell or the Fish script to use this program.  
    However, the documentation throughout this site assumes advanced fluency with the command-line itself.  
    Furthermore, you additionally need proficiency with Fish to [create packages for fish-awabbre](./Reference/Packages/index.md){data-preview}, and use the provided [Software Development Kit](./Reference/Packages/Software-Development-Kit/Expanders/index.md){data-preview}.

### Internal Built-in
Though the original `abbr` built-in is capable of creating all sorts of abbreviations, if we use the built-in methods without any complex custom functions and parsing of `commandline`, it leads to abbreviations that are:

- Fired off even when the sub-command lies in unexpected positions
- Not fired off when used with elevation commands like `run0` and `sudo`
- Hard to customize
- Require lots of boilerplate to create, and are hard to maintain
- Are hard to manage, filter, and debug
- Standardless, and not easily distributable

### Individual solutions
The problem with this approach is that multiple repetitive functions are created, violating the [DRY principle](https://en.wikipedia.org/wiki/Don%27t_repeat_yourself "Wikipedia: Don't Repeat Yourself"){data-preview}.
This leads to maintainability hell, along with difficulty, and increased time-consumption in creating abbreviations. Any simple solutions lead to abbreviations with the following inefficiencies:

- The generated abbreviations might [fire only on Enter (not spaces)](https://github.com/fish-shell/fish-shell/issues/11944#issuecomment-3478417297 "Fish issue"){data-preview}
- When not correctly handled, tokens might not expand when used with switches on the command-line.
- Unabstracted logic will be repeated to explicit handle `run0`
- The abbreviations can become quite tedious to modify
- Making complex expansions becomes harder
- Matching of the command-line with all the constraints and niche cases can be error-prone
- Because of the lengths of the scripts, these abbreviations can be harder to casually distribute on communication channels
- Because there will be so many incomplete bespoke implementations, collaboration on such abbreviations can quickly become an ordeal

### Aim
This program is designed carefully to tackle these issues; for that, it does the following:

- Makes creation of such abbreviations accessible by abstracting the complex boilerplate
- Remain customizable for complex abbreviations with the help of various switches
- Manage such abbreviations using helpers and abstracted identity databases
- Lets the distribution of such abbreviations originate multiple sources (like possible with completions), and allow them to them co-exist.
- Improve upon the `abbr` built-in
	- Once the user escapes the *Sub-Command* in the current command, you don't have to escape it again
	- Unlike the `abbr` built-in, the flags modifying the argument treatment don't modify the argument structure itself. (doesn't accept values if it is already setup to be provided as a positional)
	- Add features and conveniences exclusive to fish-awabbre
- Make management and debugging of such abbreviations easier with different sub-commands
- Make abbreviations more extendable and abstractions with a Software Development Kit
- Distribute these awabbres in a federated architecture, allowing parts from multiple sources to cooperate

## Documentation
| Section | Summary |
| ------- | ------- |
| [Guides](Guides/index.md){data-preview} | Task-oriented instructions for installing, distributing, and using fish-awabbre. |
| [Reference](Reference/index.md){data-preview} | Complete details of the command-line arguments, configuration, and packages. |
