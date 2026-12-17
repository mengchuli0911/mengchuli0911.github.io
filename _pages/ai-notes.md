---
layout: page
permalink: /ai-notes/
title: AI Notes
description: "AI-generated notes from Mengchu Li’s personal study."
---

<p class="notes-intro">I use AI to explore new topics and rewrite AI-generated articles to make them easier to follow. I am sharing these notes in case anyone finds them useful. No credit needed. If you have any questions or suggestions, please <a href="mailto:{{ site.data.profile.email }}">email me</a>.</p>

{% for note in site.data.ai_notes %}
<article class="study-note">
  <div class="note-heading">
    <h2><a href="{{ note.pdf | relative_url | escape }}" type="application/pdf">{{ note.title | escape }}<span class="visually-hidden"> (PDF)</span></a></h2>
    {% if note.category and note.category != empty %}<span class="note-category">{{ note.category | escape }}</span>{% endif %}
  </div>
  {% if note.abstract and note.abstract != empty %}
  <details class="note-abstract">
    <summary title="Abstract"><span class="visually-hidden">Abstract for {{ note.title | escape }}</span></summary>
    <p>{{ note.abstract | escape }}</p>
  </details>
  {% endif %}
</article>
{% else %}
<p class="notes-empty">No notes yet.</p>
{% endfor %}
