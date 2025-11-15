

# Troubleshooting Flowchart

Quick diagnostic guide to resolve common issues with the Claude Code Optimization Framework.

## 🚨 Commands Not Working

```
Commands not appearing in Claude Code?
│
├─❓ Did you restart VS Code after installation?
│  │
│  ├─ NO → ⚠️  RESTART VS CODE NOW
│  │         Close completely and reopen
│  │         This is required for commands to load
│  │         ✅ Try command again
│  │
│  └─ YES → Continue to next step
│
├─❓ Are command files in the correct location?
│  │
│  ├─ Check location:
│  │  Windows: %USERPROFILE%\.claude\commands\
│  │  Mac/Linux: ~/.claude/commands/
│  │
│  ├─ Run verification:
│  │  .\verify.ps1 (Windows)
│  │  ./verify.sh (Mac/Linux)
│  │
│  ├─ If files missing → Run setup again:
│  │  .\setup.ps1 --commands-only
│  │  ./setup.sh --commands-only
│  │
│  └─ If files present → Continue to next step
│
├─❓ Are files valid .md format?
│  │
│  ├─ Check file extensions:
│  │  Should be: optimize.md (correct)
│  │  Not: optimize.txt or optimize.md.txt
│  │
│  ├─ Check file contents:
│  │  Should start with: ---
│  │  Should have: description: field
│  │  Should have: ---
│  │
│  └─ If invalid → Re-run setup
│
└─❓ Check VS Code logs
   │
   ├─ View → Output → Select "Claude Code"
   │
   ├─ Look for errors like:
   │  "Failed to load command"
   │  "Invalid YAML frontmatter"
   │  "Permission denied"
   │
   └─ See "Common Errors" section below
```

---

## 🐌 Setup Taking Too Long / Hanging

```
Setup script not completing?
│
├─❓ Is it actually hung or just slow?
│  │
│  ├─ Wait 2-3 minutes
│  │  Sometimes network is slow
│  │  Downloading files takes time
│  │
│  └─ Still hung → Continue
│
├─❓ Check internet connection
│  │
│  ├─ Test: ping github.com
│  │
│  ├─ If failing → Check firewall/proxy
│  │  May need to configure git proxy
│  │  git config --global http.proxy http://proxy:port
│  │
│  └─ If working → Continue
│
├─❓ Check disk space
│  │
│  ├─ Need: ~10MB free
│  │
│  ├─ Windows: dir C:\Users\YourName\.claude
│  │  Mac/Linux: df -h ~/.claude
│  │
│  └─ If low → Free up space
│
└─❓ Check permissions
   │
   ├─ Windows: Run PowerShell as Administrator
   │  Mac/Linux: Check ~/.claude is writable
   │
   ├─ Test write:
   │  echo "test" > ~/.claude/test.txt
   │
   └─ If fails → Fix permissions
      chmod 755 ~/.claude
```

---

## ❌ Setup Failed with Errors

```
Setup completed with errors?
│
├─❓ What component failed?
│  │
│  ├─ Commands failed
│  │  └─ Check: ~/.claude/commands/ exists
│  │     Fix: mkdir -p ~/.claude/commands
│  │     Retry: ./setup.sh --commands-only
│  │
│  ├─ Templates failed
│  │  └─ Check: ~/.claude/CLAUDE.md writable
│  │     Fix: Backup existing file first
│  │     Retry: ./setup.sh --templates-only
│  │
│  └─ Agents failed
│     └─ Check: ~/.claude/agents/ exists
│        Fix: mkdir -p ~/.claude/agents
│        Retry: Setup agents manually
│
├─❓ Permission denied errors?
│  │
│  ├─ Windows → Run as Administrator
│  │
│  ├─ Mac/Linux → Check ownership
│  │  ls -la ~/.claude
│  │  chown -R $USER ~/.claude
│  │
│  └─ Retry setup
│
└─❓ Network errors?
   │
   ├─ Check: Can access GitHub
   │  curl https://raw.githubusercontent.com/dtolan/Claude_Code_Optimization/main/README.md
   │
   ├─ If fails → Firewall/proxy issue
   │  Configure git proxy or download manually
   │
   └─ If works → Retry setup
```

---

## 🔧 Command Works But Behaves Strangely

```
Command runs but gives unexpected results?
│
├─❓ Is it the right command?
│  │
│  ├─ Run: /discover-commands
│  │  Check command description
│  │  Verify you're using correct one
│  │
│  └─ Check related commands for alternatives
│
├─❓ Are you using correct syntax?
│  │
│  ├─ Check command docs
│  │  Each command has examples
│  │  Parameters might be required
│  │
│  ├─ Common mistakes:
│  │  /command arg (correct)
│  │  /command "arg with spaces" (correct)
│  │  /command arg --flag (correct)
│  │
│  └─ Try simpler version first
│
├─❓ Is CLAUDE.md interfering?
│  │
│  ├─ Check: ~/.claude/CLAUDE.md
│  │  Look for conflicting instructions
│  │  Might override command behavior
│  │
│  ├─ Test: Temporarily rename CLAUDE.md
│  │  mv ~/.claude/CLAUDE.md ~/.claude/CLAUDE.md.test
│  │  Try command again
│  │
│  └─ If works → Fix CLAUDE.md conflict
│
└─❓ Is it a command bug?
   │
   ├─ Check: GitHub issues
   │  https://github.com/dtolan/Claude_Code_Optimization/issues
   │
   ├─ Report: If not already reported
   │  Include command name
   │  Include expected vs actual behavior
   │  Include error messages
   │
   └─ Workaround: Use manual approach until fixed
```

---

## 🔁 Tool Paths Keep Getting Forgotten

```
Claude keeps asking for Python/Node path?
│
├─❓ Did you use /configure-tool?
│  │
│  ├─ NO → Run /configure-tool
│  │       /configure-tool python C:\Python311\python.exe
│  │       This persists the path
│  │
│  └─ YES → Continue
│
├─❓ Is path saved in project CLAUDE.md?
│  │
│  ├─ Check file: ./CLAUDE.md (project root)
│  │
│  ├─ Look for section:
│  │  ## Runtime Environment & Tool Paths
│  │  ### Python
│  │  ```bash
│  │  C:\Python311\python.exe
│  │  ```
│  │
│  ├─ If missing → Run /configure-tool again
│  │
│  └─ If present → Continue
│
├─❓ Is project CLAUDE.md being loaded?
│  │
│  ├─ Run: /memory
│  │  Check if project CLAUDE.md appears
│  │
│  ├─ If not loaded → Check file location
│  │  Must be in project root
│  │  Not in subdirectory
│  │
│  └─ If loaded but path not working → File corrupted?
│     Re-run /configure-tool
│
└─❓ Did you /clear recently?
   │
   ├─ Paths persist in CLAUDE.md files
   │  Not affected by /clear
   │
   ├─ BUT session variables are lost
   │  Reload happens next tool call
   │
   └─ Try running command again
      Path should be found from CLAUDE.md
```

---

## 🚀 Optimization Not Showing Results

```
Using framework but not seeing token savings?
│
├─❓ Are you in Plan Mode?
│  │
│  ├─ Check: Bottom of VS Code (mode indicator)
│  │
│  ├─ If not Plan Mode → Enable it:
│  │  Settings → Claude Code → Default Mode → Plan
│  │  OR just ask Claude to plan first
│  │
│  └─ Plan Mode prevents costly mistakes
│     Biggest source of savings
│
├─❓ Are you using the commands?
│  │
│  ├─ Run: /discover-commands
│  │  See what's available
│  │
│  ├─ Key commands for savings:
│  │  /analyze-project → Before exploring
│  │  /plan-work → Before big tasks
│  │  /context-status → Monitor usage
│  │  /clear-smart → When context full
│  │
│  └─ Commands are tools, you must use them
│
├─❓ Are you following CLAUDE.md guidance?
│  │
│  ├─ Check: ~/.claude/CLAUDE.md loaded
│  │  Run /memory to verify
│  │
│  ├─ Key principles:
│  │  - Batch operations in parallel
│  │  - Use focused reads (not broad exploration)
│  │  - Clear context every 15-20 exchanges
│  │
│  └─ These principles reduce waste
│
└─❓ What kind of work are you doing?
   │
   ├─ Simple tasks → Limited savings possible
   │  "Fix this typo" → Already efficient
   │
   ├─ Complex tasks → Big savings potential
   │  "Add authentication" → Plan first!
   │
   └─ Savings come from:
      - Preventing wrong approaches (Plan Mode)
      - Reducing file reads (/analyze-project)
      - Smart context management (/clear-smart)
      - Efficient workflows (/plan-work)
```

---

## 📊 Can't Tell If It's Working

```
Want to see actual savings?
│
├─ Currently: No built-in analytics (coming in v1.2)
│
├─ Manual verification:
│  │
│  ├─ Check context usage:
│  │  /context-status
│  │  Shows current token usage
│  │
│  ├─ Compare before/after:
│  │  Track tokens over several sessions
│  │  With framework vs without
│  │
│  └─ Look for these signs:
│     - Fewer "read this file" requests
│     - More focused responses
│     - Less backtracking
│     - Faster task completion
│
└─ Coming soon:
   /framework-stats command
   Will show actual savings over time
```

---

## 🔥 Common Error Messages

### "Command not found"

**Cause**: VS Code hasn't loaded commands yet

**Fix**:
1. Restart VS Code completely
2. Verify files in ~/.claude/commands/
3. Check file extensions (.md not .txt)

---

### "Invalid YAML frontmatter"

**Cause**: Command file syntax error

**Fix**:
1. Open command file
2. Check first 3 lines:
   ```markdown
   ---
   description: text here
   model: sonnet
   ---
   ```
3. Ensure correct format (no extra spaces, proper newlines)
4. Re-run setup if unsure: `./setup.sh --commands-only`

---

### "Permission denied"

**Cause**: Can't write to ~/.claude/

**Fix**:
- **Windows**: Run PowerShell as Administrator
- **Mac/Linux**: Fix permissions
  ```bash
  sudo chown -R $USER ~/.claude
  chmod 755 ~/.claude
  chmod 644 ~/.claude/*
  ```

---

### "CLAUDE.md already exists"

**Cause**: Setup protecting existing file

**Fix**:
1. **Keep existing**: Setup will create backup
2. **Replace**: Delete old file first
3. **Merge**: Manually combine old + new
   - See docs/migration-guide.md

---

### "Network error" / "Failed to fetch"

**Cause**: Can't reach GitHub

**Fix**:
1. Check internet: `ping github.com`
2. Check firewall/proxy settings
3. Manual installation:
   - Download ZIP from GitHub
   - Extract and run local setup
   - See SETUP.md for manual install

---

## 🆘 Still Stuck?

If none of these solutions work:

1. **Run verification script**:
   ```bash
   .\verify.ps1    # Windows
   ./verify.sh     # Mac/Linux
   ```
   Shows exactly what's wrong

2. **Check GitHub Issues**:
   https://github.com/dtolan/Claude_Code_Optimization/issues
   Your problem might be already reported

3. **Create new issue**:
   Include:
   - Operating system
   - VS Code version
   - Error messages (exact text)
   - What you tried
   - Verification script output

4. **Ask Claude directly**:
   Claude Code can help debug issues
   Paste error messages and ask for help

---

## 💡 Prevention Tips

Avoid common issues:

✅ **Always restart VS Code after setup**
✅ **Run verify script after installation**
✅ **Keep files backed up** (setup does this automatically)
✅ **Don't edit command files** unless you know YAML
✅ **Update regularly**: `git pull && ./setup.sh`
✅ **Read command docs** before first use

---

## 🔗 Quick Links

- [Full Setup Guide](../SETUP.md)
- [FAQ](faq.md)
- [Commands Documentation](../commands/README.md)
- [GitHub Issues](https://github.com/dtolan/Claude_Code_Optimization/issues)
- [Beginner's Guide](what-is-claude-code.md)
