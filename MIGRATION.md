# Migration Guide: .skill Archives → VS Code Copilot Format

This guide explains what changed in version 2.0.0 and how to use the new format.

## What Changed

### Version 1.0.0 (Old Format)
- Skills packaged as `.skill` ZIP archives
- Each archive contained a `SKILL.md` file
- Required manual extraction to use
- Less integrated with VS Code Copilot

### Version 2.0.0 (New Format)
- Skills are now directories with `SKILL.md` files
- No ZIP archives - direct access to markdown
- Native VS Code Copilot integration
- Multi-agent support via `AGENTS.md`
- Auto-discovery by Copilot

## Breaking Changes

### 1. File Structure

**Old:**
```
accessibility-skills-complete/
  audit/
    accessibility-audit.skill          # ZIP archive
    accessibility-code.skill           # ZIP archive
    ...
```

**New:**
```
accessibility-skills-complete/
  audit/
    accessibility-audit/
      SKILL.md                         # Direct markdown file
    accessibility-code/
      SKILL.md
    ...
```

### 2. Usage

**Old:**
- Had to manually extract `.skill` archives
- Could use with Claude but not optimized for VS Code Copilot

**New:**
- Copy directly to `.github/copilot/`
- VS Code Copilot auto-discovers skills
- Use `@workspace Use [skill-name]` in Copilot Chat

### 3. Multi-Agent Support

**Old:**
- `cowork-agent-audit/` had separate `.md` files for each agent
- No standard format for multi-agent coordination

**New:**
- `cowork-agent-audit/AGENTS.md` - Unified agent definitions
- Standard format for VS Code Copilot
- Better agent coordination and invocation

## Migration Steps

### If You Were Using .skill Archives

1. **Update Your Local Copy**
   ```bash
   cd /path/to/claude-skills
   git pull origin main
   ```

2. **Remove Old Extracted Files** (if any)
   ```bash
   # The .skill archives have been automatically removed
   # All skills are now in directories with SKILL.md files
   ```

3. **Update Your Project Integration**
   ```bash
   # Remove old integration (if any)
   rm -rf .github/copilot/old-skills
   
   # Copy new format
   cp -r /path/to/claude-skills/accessibility-skills-complete .github/copilot/
   ```

### If You Had Custom Modifications

1. **Locate Your Modified .skill Archives**
   ```bash
   # Find where you extracted them
   find . -name "SKILL.md" -path "*/.skill-extract/*"
   ```

2. **Compare with New Version**
   ```bash
   # Use diff to see what you changed
   diff old-extracted/SKILL.md new-version/SKILL.md
   ```

3. **Apply Your Customizations**
   - Copy the new skill directory
   - Re-apply your modifications to the new `SKILL.md`
   - Test with VS Code Copilot

### If You Created Custom .skill Archives

1. **Extract Your Archive**
   ```bash
   mkdir my-custom-skill
   unzip my-custom-skill.skill -d my-custom-skill/
   ```

2. **Verify Frontmatter**
   Ensure your `SKILL.md` has proper YAML frontmatter:
   ```yaml
   ---
   name: my-custom-skill
   description: Clear description of when to use this skill
   category: custom
   ---
   ```

3. **Copy to Project**
   ```bash
   cp -r my-custom-skill .github/copilot/
   ```

## Compatibility Matrix

| Format | VS Code Copilot | Claude (Web) | Claude Desktop |
|--------|----------------|--------------|----------------|
| `.skill` archives (v1.0) | ❌ Not supported | ✅ Yes (manual) | ✅ Yes (manual) |
| `SKILL.md` directories (v2.0) | ✅ Native support | ✅ Yes | ✅ Yes |
| `AGENTS.md` (v2.0) | ✅ Native support | ⚠️ Partial | ⚠️ Partial |

## Benefits of Migration

### Before (v1.0)
```
1. Download .skill archive
2. Manually extract SKILL.md
3. Copy to custom location
4. Reference in prompts manually
5. No auto-discovery
```

### After (v2.0)
```
1. Copy skill directory to .github/copilot/
2. VS Code auto-discovers it
3. Use @workspace Use [skill-name]
4. Copilot applies skill automatically
```

### Improvements

✅ **Auto-discovery** - No manual skill management  
✅ **Better integration** - Native VS Code Copilot support  
✅ **Multi-agent** - Coordinated reviews via AGENTS.md  
✅ **Easier updates** - Git pull to get latest skills  
✅ **Simpler structure** - No ZIP archives to manage  
✅ **Better documentation** - README and QUICKSTART guides  

## Backward Compatibility

### Can I Still Use .skill Archives?

No. Version 2.0.0 removed all `.skill` ZIP archives. All skills are now:
- Directories with `SKILL.md` files
- Ready for VS Code Copilot
- Simpler to use and modify

### What If I Have Old .skill Files?

1. **Option 1: Use the New Format**
   - Recommended
   - Get latest from this repository
   - Copy to `.github/copilot/`

2. **Option 2: Extract Manually**
   ```bash
   unzip old-skill.skill -d new-skill-directory/
   ```

3. **Option 3: Check Git History**
   ```bash
   # Find old .skill files in git history
   git log --all --full-history -- "*.skill"
   
   # Checkout old version if needed
   git checkout <commit-hash> path/to/skill.skill
   ```

## Rollback Instructions

If you need to rollback to v1.0.0 format:

```bash
# Checkout previous version
git checkout v1.0.0

# Or download specific commit
git clone --branch v1.0.0 https://github.com/yourusername/claude-skills.git
```

**Note**: v1.0.0 uses `.skill` archives and doesn't have VS Code Copilot integration.

## FAQ

### Q: Do I need to change my existing prompts?

**A:** If you were manually referencing skills in prompts, the skill names remain the same. If using VS Code Copilot, the new format is easier:

Old way (manual):
```
Using the accessibility-audit skill from the extracted SKILL.md file at /path/to/skill...
```

New way (VS Code Copilot):
```
@workspace Use accessibility-audit
```

### Q: Can I mix old and new formats?

**A:** No. The repository now only contains the new format. All `.skill` archives have been removed and replaced with `SKILL.md` directories.

### Q: What about the cowork-agent-audit agents?

**A:** Individual agent `.md` files still exist for reference, but the main interface is now `AGENTS.md` which defines all agents in one file for VS Code Copilot.

### Q: How do I update my skills?

**A:** Simply pull the latest from git:
```bash
cd /path/to/claude-skills
git pull origin main

# Then update your project
cp -r accessibility-skills-complete /path/to/your/project/.github/copilot/
```

### Q: Can I still use these skills outside VS Code?

**A:** Yes! The `SKILL.md` files work with:
- VS Code Copilot (best integration)
- Claude Web Interface (copy/paste skill content)
- Claude Desktop (reference in prompts)
- Any AI tool that accepts markdown instructions

## Getting Help

- **Issues with migration**: Open an issue on GitHub
- **Questions about new format**: See [QUICKSTART.md](QUICKSTART.md)
- **VS Code Copilot docs**: [Official Documentation](https://code.visualstudio.com/docs/copilot/copilot-customization)

## Timeline

- **v1.0.0** (Legacy): `.skill` ZIP archives
- **v2.0.0** (Current): VS Code Copilot `SKILL.md` format
- **Future**: Enhanced multi-agent coordination, additional skills

---

**Ready to use the new format?** See [QUICKSTART.md](QUICKSTART.md) to get started in under 5 minutes!
