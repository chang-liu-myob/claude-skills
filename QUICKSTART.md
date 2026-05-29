# Quick Start Guide - VS Code Copilot Skills

This guide will help you start using these skills with VS Code Copilot in under 5 minutes.

## 🚀 Quick Setup (3 steps)

### 1. Copy Skills to Your Project

Choose one of these options:

**Option A: Copy All Skills**
```bash
cd /path/to/your/project
mkdir -p .github/copilot
cp -r /path/to/claude-skills/accessibility-skills-complete .github/copilot/
cp -r /path/to/claude-skills/cowork-agent-audit .github/copilot/
cp -r /path/to/claude-skills/design-skills .github/copilot/
```

**Option B: Copy Specific Skills Only**
```bash
cd /path/to/your/project
mkdir -p .github/copilot

# Copy just the accessibility audit skill
cp -r /path/to/claude-skills/accessibility-skills-complete/audit/accessibility-audit .github/copilot/

# Copy the multi-agent review system
cp /path/to/claude-skills/cowork-agent-audit/AGENTS.md .github/copilot/
cp /path/to/claude-skills/cowork-agent-audit/SKILL.md .github/copilot/design-review-cowork.md
```

**Option C: Copy to User-Level VS Code Settings** (available in all projects)
```bash
# macOS/Linux
cp -r /path/to/claude-skills/accessibility-skills-complete ~/.vscode/copilot/skills/

# Windows
copy /path/to/claude-skills/accessibility-skills-complete %APPDATA%\Code\User\copilot\skills\
```

### 2. Verify Skills Are Loaded

1. Open VS Code
2. Open Copilot Chat (`Cmd+I` or `Ctrl+I`)
3. Type: `@workspace list skills`
4. You should see your skills listed

### 3. Try Your First Skill

In Copilot Chat, try one of these:

```
@workspace Use the accessibility-audit skill to review this component
```

```
@workspace Run contrast-checker on this CSS file
```

```
@workspace Use accessibility-advisor to help build a business case for accessibility
```

## 📋 Most Useful Skills to Start With

### For Accessibility Work

1. **accessibility-audit** - General purpose accessibility review
   ```
   @workspace Use accessibility-audit to review [file/component/design]
   ```

2. **contrast-checker** - Quick color contrast verification
   ```
   @workspace Use contrast-checker to verify this color palette
   ```

3. **keyboard-focus-auditor** - Keyboard navigation review
   ```
   @workspace Use keyboard-focus-auditor on this interactive component
   ```

### For Design Review

1. **design-review-cowork** - Multi-perspective comprehensive review
   ```
   @workspace Use design-review-cowork to review this React component with all agents
   ```

2. **ux-designer** agent - UX and usability focus
   ```
   @workspace Use the ux-designer agent to evaluate this user flow
   ```

### For Planning

1. **accessibility-advisor** - Strategy and business case
   ```
   @workspace Use accessibility-advisor to create an accessibility roadmap
   ```

2. **wcag-checklist** - Compliance checklist generation
   ```
   @workspace Use wcag-checklist to generate a WCAG 2.1 AA checklist
   ```

## 🎯 Common Use Cases

### Use Case 1: Review a React Component

```
1. Open the component file in VS Code
2. Open Copilot Chat (Cmd+I)
3. Type:
   @workspace Use design-review-cowork to review this component
   
4. Copilot will invoke multiple agents:
   - Accessibility specialist
   - UX designer
   - Frontend engineer
   - Design critic
   - Orchestrator (synthesizes findings)
   
5. Get a comprehensive report with:
   - Executive summary
   - Prioritized findings
   - Specific fix instructions
   - Testing checklist
```

### Use Case 2: Check Color Contrast

```
1. Select your CSS/SCSS file or color palette
2. In Copilot Chat:
   @workspace Use contrast-checker to verify all color combinations
   
3. Get:
   - Pass/fail for each color pair
   - Exact contrast ratios
   - WCAG compliance level
   - Suggested fixes
```

### Use Case 3: Generate Accessibility Test Plan

```
1. In Copilot Chat:
   @workspace Use a11y-test-plan to create tests for [feature/component]
   
2. Get:
   - Prioritized test cases
   - Manual testing steps
   - Automated test suggestions
   - Screen reader test scripts
```

### Use Case 4: Design Handoff Documentation

```
1. In Copilot Chat:
   @workspace Use accessibility-annotations to document this design for developers
   
2. Get:
   - Accessibility requirements
   - ARIA annotations
   - Keyboard interaction specs
   - Focus management notes
```

## 🔍 Skill Discovery

### List All Available Skills

```
@workspace list skills
```

### Search for Specific Skills

```
@workspace What skills are available for accessibility?
```

```
@workspace What skills can help with WCAG compliance?
```

### Get Skill Information

```
@workspace Tell me about the accessibility-audit skill
```

## 💡 Tips & Tricks

### 1. Combine Skills in Sequence

```
@workspace Use accessibility-audit to review this page

[Review findings]

@workspace Use contrast-checker to verify the specific color issues found

[Get detailed contrast analysis]

@workspace Use accessibility-annotations to document the required fixes
```

### 2. Use Skills on Multiple Files

```
@workspace Use accessibility-code to review all components in src/components/
```

### 3. Ask Follow-up Questions

```
@workspace Use wcag-compliance-auditor on this form

[Get report]

@workspace How do I fix the keyboard navigation issues you found?

@workspace Generate Playwright tests for those fixes
```

### 4. Customize Skill Behavior

Copy a skill to your project and modify the `SKILL.md`:

```bash
cp -r /path/to/claude-skills/accessibility-skills-complete/audit/accessibility-audit .github/copilot/my-custom-audit

# Edit .github/copilot/my-custom-audit/SKILL.md
# Add project-specific standards, guidelines, or requirements
```

Then use:
```
@workspace Use my-custom-audit to review this component
```

## 🛠️ Troubleshooting

### Skills Not Showing Up

1. Check file location:
   ```bash
   ls .github/copilot/
   ```

2. Verify SKILL.md files exist:
   ```bash
   find .github/copilot -name "SKILL.md"
   ```

3. Reload VS Code:
   - `Cmd+Shift+P` (Mac) or `Ctrl+Shift+P` (Windows)
   - Type "Reload Window"

### Skill Not Triggering

1. Check the skill description matches your request
2. Be explicit: `@workspace Use [exact-skill-name]`
3. Verify the skill is in the right directory structure

### Getting Generic Responses

If Copilot isn't using your skill:

1. Be more specific:
   ❌ `@workspace Check accessibility`
   ✅ `@workspace Use accessibility-audit skill to review this component`

2. Reference the exact skill name from the directory

## 📚 Next Steps

1. **Explore the Full Skill Catalog**: See [README.md](README.md) for all 33+ skills
2. **Read Skill Documentation**: Each skill's `SKILL.md` contains detailed usage instructions
3. **Try the Multi-Agent Review**: Use `design-review-cowork` for comprehensive analysis
4. **Customize for Your Project**: Copy and modify skills to match your standards
5. **Create Your Own Skills**: See [README.md#customization](README.md#customization)

## 🎓 Learning Resources

- [VS Code Copilot Documentation](https://code.visualstudio.com/docs/copilot/overview)
- [WCAG 2.1 Quick Reference](https://www.w3.org/WAI/WCAG21/quickref/)
- [Accessibility Testing Guide](https://www.w3.org/WAI/test-evaluate/)

## ❓ Questions?

Check the main [README.md](README.md) or skill-specific documentation in each skill directory.
