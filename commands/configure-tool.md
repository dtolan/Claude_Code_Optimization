---
description: Configure tool path and save to project CLAUDE.md
model: haiku
---

Configure tool path for $ARGUMENTS and save to project CLAUDE.md for persistent use across sessions.

## Process

1. **Parse Input**
   - Format: `tool-name [path]`
   - If path not provided, ask user interactively

2. **Validate Path**
   - Test the provided path with `--version` or equivalent
   - Confirm tool works before saving

3. **Update Project CLAUDE.md**
   - Check if project CLAUDE.md exists
   - If not, offer to create from template
   - Update Runtime Environment section with tool path
   - Replace `[NOT_CONFIGURED]` or update existing path

4. **Confirm Success**
   - Show configured path
   - Confirm saved to CLAUDE.md
   - Explain this will persist across sessions

## Tool Path Testing Commands

Common version checks:
- Python: `python --version` or `python -V`
- Node.js: `node --version` or `node -v`
- Java: `java -version`
- Ruby: `ruby --version`
- Go: `go version`
- Rust: `rustc --version`

## Output Format

```
Configuring [TOOL]...

Path provided: [PATH]
Testing: [PATH] --version
✅ Verified: [TOOL] [VERSION]

Checking project CLAUDE.md...
[Status: exists / creating new]

Updating Runtime Environment section...
✅ Configured [TOOL]: [PATH]
💾 Saved to ./CLAUDE.md

This path will be used automatically for all future [TOOL] commands in this project.
No need to specify the full path anymore!
```

## Error Handling

### If Path Test Fails
```
❌ Path verification failed
   Command: [PATH] --version
   Error: [ERROR_MESSAGE]

The provided path doesn't seem to work.

Please provide a valid path to [TOOL], or type 'skip' to cancel:
>
```

### If No Project CLAUDE.md
```
⚠️  No project CLAUDE.md found in current directory.

This file stores project-specific configurations that persist across sessions.

Would you like me to create one? (Y/n)

[If yes: Copy from templates/project-CLAUDE.md and proceed]
[If no: Explain path won't persist, offer to continue anyway]
```

### If Tool Already Configured
```
ℹ️  [TOOL] is already configured in CLAUDE.md
   Current path: [EXISTING_PATH]

Would you like to update it? (Y/n)

[If yes: Replace with new path]
[If no: Keep existing, show current configuration]
```

## Examples

**Configure Python:**
```
/configure-tool python C:\Python311\python.exe
```

**Configure Node.js (interactive):**
```
/configure-tool node

What's the full path to node?
> /usr/local/bin/node

Testing: /usr/local/bin/node --version
✅ Verified: Node.js v18.17.0

✅ Configured node: /usr/local/bin/node
💾 Saved to ./CLAUDE.md
```

**Configure Java:**
```
/configure-tool java "C:\Program Files\Java\jdk-17\bin\java.exe"
```

## Supported Tools

- **python** - Python interpreter
- **node** - Node.js runtime
- **npm** - Node package manager
- **java** - Java JDK
- **mvn** - Apache Maven
- **gradle** - Gradle build tool
- **ruby** - Ruby interpreter
- **go** - Go compiler
- **rust** / **rustc** - Rust compiler
- **cargo** - Rust package manager
- **dotnet** - .NET CLI
- **php** - PHP interpreter
- **composer** - PHP dependency manager

For unlisted tools, the command will still work—just provide the tool name and path.

## What Gets Saved

The path is saved in project `CLAUDE.md` under:

```markdown
## Runtime Environment & Tool Paths

### [Tool Name]
```bash
[YOUR_PATH_HERE]
```
```

This section is loaded at every session start, ensuring Claude always uses the correct path.

## Benefits

✅ **Never specify full path again** - Claude reads from CLAUDE.md
✅ **Survives `/clear`** - Configuration persists across sessions
✅ **Team consistency** - Commit CLAUDE.md to git
✅ **Project-specific** - Different projects can use different versions
✅ **Prevents errors** - No more "command not found" failures

## Related Commands

- `/project-init` - Full interactive project setup
- `/memory` - View current CLAUDE.md configuration

## Notes

- Paths with spaces should be quoted: `"/path/with spaces/tool.exe"`
- Windows paths use backslashes: `C:\Path\To\Tool.exe`
- Unix paths use forward slashes: `/usr/local/bin/tool`
- Tool configuration is **project-specific** (per CLAUDE.md file)
- To configure globally for all projects, edit `~/.claude/CLAUDE.md` instead
