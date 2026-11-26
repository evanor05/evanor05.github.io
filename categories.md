---
layout: archive-taxonomies
type: categories
title: 分类
permalink: /categories/
---

{% assign visible_categories = 0 %}
<div class="category-guide">
  {% for category in site.data.categories %}
    {% assign category_posts = site.categories[category.name] %}
    {% if category_posts %}
      {% assign visible_categories = visible_categories | plus: 1 %}
      <section class="category-guide-item">
        <h2>{{ category.name }}</h2>
        <p>{{ category.description }}</p>
      </section>
    {% endif %}
  {% endfor %}
</div>

{% if visible_categories == 0 %}
<p class="empty-state">还没有文章。</p>
{% endif %}
