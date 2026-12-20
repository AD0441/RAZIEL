#!/usr/bin/env python3
"""Export the bundled help to readable GitHub Markdown. No network or user data."""
from pathlib import Path
import argparse
import json
import re

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--check', action='store_true', help='Fail if the generated documentation is stale.')
args = parser.parse_args()
root = Path(__file__).resolve().parent.parent
resources = root / 'Sources/RadioWorkbench/Resources'
translations = json.loads((resources / 'Translations.json').read_text())
labels = {
    'es': ['Ayuda de RAZIEL', 'Punto de partida', 'Necesitas', 'Pasos', 'Resultado esperado', 'Dónde queda guardado', 'Ver también'],
    'en': ['RAZIEL Help', 'Starting point', 'You need', 'Steps', 'Expected result', 'Where it is saved', 'See also'],
}
sections = {
    'es': {'start': 'Primeros pasos', 'tasks': 'Cómo se usa', 'glossary': 'Glosario', 'problems': 'Problemas frecuentes', 'data': 'Datos y requisitos'},
    'en': {'start': 'Getting started', 'tasks': 'How to use RAZIEL', 'glossary': 'Glossary', 'problems': 'Troubleshooting', 'data': 'Data and requirements'},
}
for language in ['es', 'en']:
    book = json.loads((resources / 'Help' / (language + '.json')).read_text())
    articles = {a['id']: a for a in book['articles']}
    assert len(articles) == len(book['articles'])
    def resolve(text):
        return re.sub(r'\{\{([^{}]+)\}\}', lambda m: '**' + (translations.get(m[1], m[1]) if language == 'en' else m[1]) + '**', text)
    header, start, requirements, steps, result, location, related = labels[language]
    lines = ['<!-- Generated from bundled Help/' + language + '.json; edit that source, then run script/export_help.py. -->', '# ' + header, '', '[Español](HELP.es.md) · [English](HELP.en.md)', '']
    for section, name in sections[language].items():
        lines += ['## ' + name, '']
        for a in book['articles']:
            if a['section'] == section:
                lines += ['- [' + a['title'] + '](#' + a['id'] + ')']
        lines += ['']
        for a in book['articles']:
            if a['section'] != section:
                continue
            lines += ['<a id="' + a['id'] + '"></a>', '### ' + a['title'], '', resolve(a['summary']), '']
            if a['start']:
                lines += ['**' + start + ':** ' + resolve(a['start']), '']
            if a['requirements']:
                lines += ['**' + requirements + '**', ''] + ['- ' + resolve(p) for p in a['requirements']] + ['']
            if a['steps']:
                lines += ['**' + steps + '**', ''] + [str(i) + '. ' + resolve(p) for i, p in enumerate(a['steps'], 1)] + ['']
            for p in a['paragraphs']:
                lines += [resolve(p), '']
            if a['result']:
                lines += ['**' + result + ':** ' + resolve(a['result']), '']
            if a['location']:
                lines += ['**' + location + ':** ' + resolve(a['location']), '']
            if a['related']:
                lines += ['**' + related + '**', '']
                for target in a['related']:
                    lines += ['- [' + articles[target]['title'] + '](#' + target + ')']
                lines += ['']
    destination = root / 'docs' / ('HELP.' + language + '.md')
    text = '\n'.join(lines)
    if args.check:
        if not destination.exists() or destination.read_text() != text:
            raise SystemExit(str(destination.relative_to(root)) + ' is stale; run script/export_help.py')
    else:
        destination.write_text(text)
    print(str(destination.relative_to(root)), len(articles), 'articles')
