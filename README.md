# Claude Skills for VS Code Copilot

A comprehensive collection of reusable skills for VS Code Copilot, focusing on accessibility review, design critique, UX analysis, and frontend code quality.

## 📦 Collections

### Accessibility Skills (`accessibility-skills-complete/`)

Production-ready accessibility skill suite organized by workflow stage with **33 specialized skills**.

#### Strategy (3 skills)
- **accessibility-advisor** - Build business case for accessibility, ROI framing, legal risk assessment
- **futures-wheel** - Second-order consequence analysis for design decisions
- **wcag-checklist** - WCAG 2.1/2.2 compliance checklist generator

#### Audit (18 skills)
- **full-accessibility-audit** - Comprehensive WCAG audit across all criteria
- **accessibility-audit** - Design-layer accessibility review
- **accessibility-code** - Code-level accessibility implementation review
- **accessibility-copy** - Content and copywriting accessibility
- **accessible-forms** - Form accessibility specialist
- **accessible-tables** - Data table accessibility
- **alt-text-generator** - Context-aware alt text generation
- **cognitive-accessibility** - Cognitive load and readability analysis
- **contrast-checker** - Color contrast WCAG compliance
- **design-review-cowork** - Multi-agent design review coordination
- **design-system-drift** - Design system consistency auditor
- **disability-testing** - Disability simulation and testing guidance
- **keyboard-focus-auditor** - Keyboard navigation and focus management
- **mobile-touch-auditor** - Mobile and touch accessibility
- **motion-auditor** - Animation and motion sensitivity
- **pdf-document-accessibility** - PDF accessibility compliance
- **video-media-accessibility** - Video and media accessibility
- **wcag-compliance-auditor** - WCAG compliance verification

#### Audience (3 skills)
- **dei-auditor** - DEI and inclusive language review
- **kids-ux-auditor** - Child-friendly UX patterns
- **older-audiences-auditor** - Senior-friendly design patterns

#### Ethics (4 skills)
- **ai-transparency-auditor** - AI transparency and disclosure
- **black-mirror-auditor** - Ethical technology impact assessment
- **gamification-auditor** - Ethical gamification review
- **privacy-first-auditor** - Privacy-first design patterns

#### Test (3 skills)
- **a11y-test-plan** - Accessibility test plan generator
- **playwright-accessibility-auditor** - Playwright accessibility test generation
- **screen-reader-scripting** - Screen reader test script generator

#### Handoff (2 skills)
- **accessibility-annotations** - Design handoff accessibility annotations
- **design-handoff** - Complete design handoff documentation

### Multi-Agent Design Review (`cowork-agent-audit/`)

Comprehensive prototype review system using specialized agents:

- **accessibility** - WCAG compliance and assistive technology expert
- **ux-designer** - User flows, information architecture, visual hierarchy
- **frontend** - Code quality, performance, component architecture
- **design-critic** - Strategic alignment, competitive positioning, business impact
- **orchestrator** - Synthesizes findings into actionable report

See `cowork-agent-audit/AGENTS.md` for agent definitions.

### Design Skills (`design-skills/`)

- **futures-wheel** - Strategic foresight and consequence mapping

## 🚀 Installation & Usage

### For VS Code Copilot

1. **Copy skills to your project**:
   ```bash
   # Copy all accessibility skills
   cp -r accessibility-skills-complete/ /path/to/your/project/.github/copilot/
   
   # Or copy specific skills
   cp -r accessibility-skills-complete/audit/accessibility-audit /path/to/your/project/.github/copilot/
   ```

2. **Copy agent definitions**:
   ```bash
   # Copy the multi-agent review system
   cp cowork-agent-audit/AGENTS.md /path/to/your/project/.github/copilot/
   cp cowork-agent-audit/SKILL.md /path/to/your/project/.github/copilot/
   ```

3. **Skills are auto-discovered**: VS Code Copilot will automatically discover any `SKILL.md` files in:
   - `.github/copilot/`
   - Root directory
   - Any subdirectories

4. **Invoke skills in Copilot Chat**:
   ```
   @workspace Use the accessibility-audit skill to review this component
   ```
   
   ```
   @workspace Run the full-accessibility-audit on the current page
   ```

### Skill Structure

Each skill directory contains:
- `SKILL.md` - Main skill file with YAML frontmatter and instructions

Example frontmatter:
```yaml
---
name: accessibility-audit
description: Audit designs, Figma files, screenshots, or UI descriptions for accessibility issues. Use this skill whenever the user shares a design or asks about WCAG compliance.
category: audit
related-skills: contrast-checker, keyboard-focus-auditor, wcag-compliance-auditor
---
```

### Using AGENTS.md

The `AGENTS.md` file defines multiple specialized agents for coordinated reviews:

1. **Place in your project**:
   ```bash
   cp cowork-agent-audit/AGENTS.md /path/to/your/project/.github/copilot/
   ```

2. **Invoke in Copilot Chat**:
   ```
   @workspace Review this React component using the accessibility, ux-designer, and frontend agents
   ```

## 📋 Skill Categories

| Category | Purpose | When to Use |
|----------|---------|-------------|
| **Strategy** | Planning, business case, compliance roadmaps | Before starting accessibility work |
| **Audit** | Evaluation, compliance checking, issue identification | During design/development review |
| **Audience** | Specialized audience considerations | For targeted user groups |
| **Ethics** | Ethical implications, privacy, transparency | For sensitive features or AI integration |
| **Test** | Test generation, validation, automation | Before QA or deployment |
| **Handoff** | Documentation, annotations, developer handoff | During design-to-dev transition |

## 🎯 Common Workflows

### Workflow 1: New Feature Accessibility Review

```bash
1. @workspace Use accessibility-advisor to plan our accessibility approach
2. [Design work happens]
3. @workspace Use accessibility-audit to review this design
4. @workspace Use contrast-checker to verify all color combinations
5. @workspace Use accessibility-annotations to document for developers
6. [Development happens]
7. @workspace Use accessibility-code to review implementation
8. @workspace Use a11y-test-plan to generate test cases
```

### Workflow 2: Comprehensive Prototype Review

```bash
1. @workspace Use the design-review-cowork skill with all agents
   [Accessibility, UX Designer, Frontend Engineer, Design Critic, Orchestrator]
2. Review the unified report
3. Implement fixes following Claude-Code-ready instructions
4. Verify with testing checklist
```

### Workflow 3: WCAG Compliance Audit

```bash
1. @workspace Use wcag-checklist to generate compliance checklist
2. @workspace Use full-accessibility-audit for comprehensive review
3. @workspace Use specific auditors as needed:
   - keyboard-focus-auditor
   - contrast-checker
   - accessible-forms
4. @workspace Use a11y-test-plan to create verification tests
```

## 🔧 Customization

### Adding Your Own Skills

1. Create a new directory:
   ```bash
   mkdir -p my-project/.github/copilot/my-custom-skill
   ```

2. Create `SKILL.md`:
   ```markdown
   ---
   name: my-custom-skill
   description: Description of when and how to use this skill
   category: custom
   ---
   
   # My Custom Skill
   
   Your skill instructions here...
   ```

3. Skills are automatically discovered by VS Code Copilot

### Modifying Existing Skills

1. Copy the skill directory to your project
2. Edit `SKILL.md` to customize behavior
3. Add project-specific context or standards

## 📚 Documentation

Each skill collection includes:
- `README.md` - Collection overview and inventory
- Individual `SKILL.md` files - Skill-specific documentation
- `AGENTS_GUIDE.md` (for cowork-agent-audit) - Multi-agent usage guide
- `INSTALLATION.md` - Detailed setup instructions
- Example reports and outputs

## 🤝 Contributing

To add new skills to this repository:

1. Create skill directory: `category/skill-name/`
2. Create `SKILL.md` with proper frontmatter
3. Include clear description of when to trigger the skill
4. Add examples and expected outputs
5. Update this README with the new skill

## 📖 Learning Resources

- [VS Code Copilot Skills Documentation](https://code.visualstudio.com/docs/copilot/copilot-customization)
- [WCAG 2.1 Guidelines](https://www.w3.org/WAI/WCAG21/quickref/)
- [WCAG 2.2 Guidelines](https://www.w3.org/WAI/WCAG22/quickref/)
- [ARIA Authoring Practices](https://www.w3.org/WAI/ARIA/apg/)

## 📄 License

Individual skills may have their own licensing. Check each skill directory for details.

## 🏷️ Version

Current version: 2.0.0 (VS Code Copilot compatible)

**Changelog**:
- 2.0.0: Migrated from `.skill` archives to VS Code Copilot `SKILL.md` format
- 1.0.0: Initial release with `.skill` archive format
