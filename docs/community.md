---
layout: page
title: Community
lead: Learn together, share ideas and explore what our community is building.
permalink: /community/
---
This course is built around learning together. Alongside seminars and labs, students share weekly "small problem" observations from everyday life, discuss emerging AI-agent products in the class channel, and demonstrate their team projects at the final Roadshow.

<section class="community-section" markdown="1">
## STUDENT PROJECT SHOWCASE
### Projects with a purpose
The showcase highlights real-world agentic solutions built by students for social, organisational and economic problems in Singapore and the region. Every published project includes a clear statement of author consent at the bottom of its page.

{% assign visible_projects = site.projects | where_exp: 'project', 'project.consent.statement' | where_exp: 'project', 'project.consent.date' %}{% if visible_projects.size > 0 %}<div class="project-grid">{% for project in visible_projects %}<article class="project-card">{% if project.image.src and project.image.alt %}<img class="project-image" src="{{ project.image.src | relative_url }}" alt="{{ project.image.alt | escape }}">{% else %}<div class="project-image project-placeholder" aria-hidden="true"></div>{% endif %}<div class="project-card-body">{% if project.sample %}<span class="sample">Sample content</span>{% endif %}<h3><a href="{{ project.url | relative_url }}">{{ project.title | escape }}</a></h3><p>{{ project.summary | escape }}</p><p class="entry-meta">{{ project.authors | join: ', ' | escape }}<br>{{ project.cohort | escape }}</p></div></article>{% endfor %}</div>{% else %}<p>Projects from the first cohort will appear here.</p>{% endif %}

### How to submit your project


If you took the course and would like your team's project featured in the showcase:

1. **Prepare your project summary**: Follow the project page structure so readers can understand the problem, your agent architecture, how you tested it, and what you learnt.
2. **Confirm author consent**: Every listed author must provide written consent before the project is published on this public site. Signed consent records are stored off-repository, and a standard consent statement appears at the bottom of your project page.
3. **Send your submission**: <!-- TODO(user): Add the official submission channel or contact instructions. --> Coming soon.


</section><section class="community-section"><h2>PROGRAMME LEADER</h2><h3>Meet the programme leader</h3>{% assign leader = site.data.leader %}{% if leader.name != empty %}<div class="profile">{% if leader.photo != empty %}<img src="{{ leader.photo | relative_url }}" alt="{{ leader.photo_alt | escape }}">{% endif %}<div>{% if leader.sample %}<span class="sample">Sample content</span>{% endif %}<h4>{{ leader.name | escape }}</h4><p class="entry-meta">{{ leader.role | escape }}</p><p>{{ leader.bio | escape }}</p></div></div>{% else %}<p>Programme leader profile coming soon.</p>{% endif %}</section><section class="community-section"><h2>PARTNER</h2><h3>Working together</h3><div class="partners">{% for partner in site.data.partners %}<article>{% if partner.sample %}<span class="sample">Sample content</span>{% endif %}<h4>{{ partner.name | escape }}</h4><p class="entry-meta">{{ partner.type | escape }}</p><p>{{ partner.role | escape }}</p></article>{% else %}<p>Partner organisations will be listed here.</p>{% endfor %}</div></section><section class="community-section"><h2>AI ASSISTANT</h2><h3>Meet Susanna</h3><div class="assistant-panel"><img src="{{ '/assets/img/susanna-256.jpg' | relative_url }}" alt="Susanna, the course's AI assistant"><div><span class="badge">Soon</span><p>Susanna is the course's AI assistant. She is not online yet. Soon she'll answer questions about the course here.</p></div></div></section>