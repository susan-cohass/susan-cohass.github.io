---
layout: page
title: Teaching
lead: Explore the courses, their outcomes and the path through each semester.
permalink: /teaching/
---
<div data-tabs><div class="tabs" role="tablist" aria-label="Courses"><a role="tab" id="tab-undergraduate" aria-controls="undergraduate" href="#undergraduate">Undergraduate</a><a role="tab" id="tab-postgraduate" aria-controls="postgraduate" href="#postgraduate">Postgraduate</a></div><section role="tabpanel" id="undergraduate" aria-labelledby="tab-undergraduate" markdown="1">

<h2>Undergraduate</h2>


<div class="facts"><span>13 weeks</span><span>3-hour sessions</span><span>In person</span><span>Team project</span><span>Roadshow</span></div>

## Course overview

*Social Understanding and Solutions through AI-Agent Networks* is an introductory undergraduate course delivered across 13 weekly 3-hour sessions, mostly in person. It combines case-led seminars, hands-on labs, an interdisciplinary team project, and a final live showcase ("Roadshow").

## Course aims

This course helps you understand how AI agents work and why AI-agent services are changing the way social, organisational and economic problems are identified and solved. Today, small units — individuals, one-person companies and community groups — can deliver real services using agentic tools.

Across the semester, you will:

- Define real problems bottom-up from society rather than starting from technology alone.
- Turn vague ideas into clear, executable tasks and build standardised, verifiable agent projects and tools, including skills, knowledge bases and automations.
- Verify AI outputs systematically and judge when AI should — and should not — be used, weighing privacy, fairness and accountability.
- Work in a team to build and present an agentic solution to a real social problem in Singapore or the region.

## Learning outcomes

By the end of the course, you will be able to:

<div class="outcomes" markdown="1">
1. Explain how AI agents work, including their components, capabilities, limits and failure modes (such as hallucination, bias and over-reliance).
2. Define a real social, organisational or economic problem bottom-up, using at least one social-science lens.
3. Translate a vague idea into an executable task specification with acceptance criteria and a clear human–AI division of labour.
4. Build standardised, verifiable agentic projects and tools with tests, logs and version control.
5. Transfer methods to real settings and integrate agents into a working team system while managing reliability and risk.
6. Evaluate and justify AI-use decisions, including recognising when AI is not warranted.
7. Communicate a delivered agentic solution and its supporting evidence honestly to non-technical stakeholders.

</div>

## How the course is taught

- **Case-led seminars**: Each seminar opens with a real AI-agent product. Together, we examine what it delivers, who it serves and what can go wrong.
- **Hands-on labs**: You replicate a worked case step by step, then transfer the same method to your own life, study, research or work.
- **Interdisciplinary team project**: You work in teams of about five students from at least two disciplines. Each member owns one agent component (such as collector, analyst, writer or verifier) and validates it against four test types: normal, known error, rephrased and out-of-scope.
- **Shared community**: Throughout the semester, you contribute weekly "small problem" observations and follow a class channel tracking emerging AI-agent products.

## 13-week schedule

<ol class="timeline">{% for row in site.data.schedule %}<li{% if row.week == 13 %} class="roadshow"{% endif %}><span>Week {{ row.week }}</span><strong>{{ row.theme | escape }}</strong></li>{% endfor %}</ol>

## Assessment

Your work in the course is assessed through five components:

- Participation
- Group work
- Practical check
- Individual agent component
- Final team project

</section><section role="tabpanel" id="postgraduate" aria-labelledby="tab-postgraduate" markdown="1">

<h2>Postgraduate</h2>

<div markdown="0">
{% assign pg = site.data.pg_course %}{% if pg.title %}<span class="sample">Sample content</span><h3>{{ pg.title | escape }}</h3><div class="facts"><span>{{ pg.facts.weeks }} weeks</span><span>{{ pg.facts.session_length | escape }}</span><span>{{ pg.facts.format | escape }}</span></div><p>{{ pg.overview | escape }}</p><h3>Course aims</h3><ul>{% for item in pg.aims %}<li>{{ item | escape }}</li>{% endfor %}</ul><h3>Learning outcomes</h3><ol class="outcome-list">{% for item in pg.learning_outcomes %}<li>{{ item | escape }}</li>{% endfor %}</ol><h3>13-week schedule</h3><ol class="timeline">{% for row in pg.schedule %}<li{% if row.week == 13 %} class="roadshow"{% endif %}><span>Week {{ row.week }}</span><strong>{{ row.theme | escape }}</strong></li>{% endfor %}</ol><h3>Assessment</h3><ul>{% for item in pg.assessment_kinds %}<li>{{ item | escape }}</li>{% endfor %}</ul>{% else %}<p>Postgraduate course details are coming soon.</p>{% endif %}</div>
</section></div>