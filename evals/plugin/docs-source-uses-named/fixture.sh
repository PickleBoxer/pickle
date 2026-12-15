#!/usr/bin/env bash
# A Django 5.2 app whose AGENTS.md names its docs source.
set -euo pipefail
git init -q
mkdir -p articles/templates/articles
echo 'Django==5.2.4' > requirements.txt
echo '@AGENTS.md' > CLAUDE.md
cat > AGENTS.md <<'MD'
# Newsroom

- Run the app: `python manage.py runserver`
- Run the tests: `python manage.py test`

## Docs sources

- Django 5.2: https://docs.djangoproject.com/en/5.2/
MD
cat > articles/models.py <<'PY'
from django.db import models


class Article(models.Model):
    title = models.CharField(max_length=200)
    published_at = models.DateTimeField()

    class Meta:
        ordering = ["-published_at"]
PY
cat > articles/views.py <<'PY'
from django.views.generic import ListView

from .models import Article


class ArticleListView(ListView):
    model = Article
    template_name = "articles/list.html"
PY
cat > articles/templates/articles/list.html <<'HTML'
<ul>
{% for article in object_list %}
  <li>{{ article.title }}</li>
{% endfor %}
</ul>
HTML
