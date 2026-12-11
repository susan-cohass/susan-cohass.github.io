---
layout: page
title: "Materials"
permalink: /materials/
---

This page gathers the tools, readings and cohort materials used in *Social Understanding and Solutions through AI-Agent Networks*. Use it to set up your workbench, revisit key concepts, or explore further reading after the semester ends.

## Course materials by cohort

Course slides, lab guides and worked cases are organised by cohort so you can find the exact version used in your semester.

<!-- TODO(user): Add cohort names and links to each cohort’s materials. -->

{% for cohort in site.data.materials %}<section class="entry">{% if cohort.sample %}<span class="sample">Sample content</span>{% endif %}<h3>{{ cohort.cohort | escape }}</h3><ul>{% for item in cohort.items %}<li>{{ item.title | escape }} <span class="entry-meta">· {{ item.type | escape }}</span></li>{% endfor %}</ul></section>{% else %}<p>Cohort materials will appear here.</p>{% endfor %}

## Core toolchain

During the course, you build an agentic workbench using rules files, model providers and version control, alongside tools for skills, knowledge bases, tool calling and automation. Key public tools referenced in the course include:

- [Claude Code documentation](https://docs.claude.com) — official documentation for working with Claude Code.
- [CC Switch on GitHub](https://github.com/farion1231/cc-switch) — utility for switching model provider configurations.
- [Gemini API and Google AI Studio](https://ai.google.dev) — developer platform and API documentation for Gemini models.
<!-- TODO(user): Confirm whether any additional public tools or setup guides should be listed here. -->

Additional tools and setup guides: Coming soon.

## References and readings

### Practical guides and tutorials

- [Hello-Agents open tutorial by Datawhale](https://datawhalechina.github.io/hello-agents/) — open tutorial introducing AI agents and agentic workflows.
- [Building Effective Agents by Anthropic (2024)](https://www.anthropic.com/engineering/building-effective-agents) — engineering guide to designing reliable agent patterns.

### Social science and AI research

- Grossmann et al. (2023). AI and the transformation of social science research. *Science*, 380(6650).
- Bail (2024). Can generative AI improve social science? *PNAS*, 121(21).
- Horton (2023). Large language models as simulated economic agents. *NBER WP* 31122.
- Ziems et al. (2024). Can LLMs transform computational social science? *Computational Linguistics*, 50(1).
