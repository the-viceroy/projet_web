#set document(title: "Rapport du mini-projet : site web personnel", author: "Ayoub Ouali")
#set page(paper: "a4", margin: (x: 2cm, y: 1.8cm), numbering: "1 / 1")
#set text(lang: "fr", size: 10.5pt)
#set par(justify: true)

#let bleu = rgb("#1d6a8c")
#show heading.where(level: 1): it => block(above: 1.2em, below: 0.8em, width: 100%, stroke: (bottom: 1.5pt + bleu), inset: (bottom: 5pt), it)
#show heading.where(level: 2): set text(fill: bleu)

#let capture(fichier, legende) = figure(
  box(stroke: 0.5pt + luma(160), image("captures/" + fichier + ".png", width: 100%)),
  caption: legende,
)

#align(center)[
  #text(size: 10pt)[Institut International de Technologie (IIT) · 1ère année génie informatique · 2026-2027]
  #v(4pt)
  #text(size: 20pt, weight: "bold", fill: bleu)[Création d'un site web personnel]
  #v(2pt)
  Mini-projet de Programmation web I \
  Réalisé par *Ayoub Ouali* · Enseignante responsable : *Fatma Ellouze*
]

= Présentation du projet

Ce site web personnel présente mon parcours, mes compétences, mes expériences et mes projets. Il est écrit en français avec HTML, CSS et JavaScript, sans bibliothèque externe.

La page `index.html` contient le titre du site, le menu de navigation et une `iframe`. Chaque onglet du menu charge sa page dans cette `iframe` grâce à l'attribut `target`, de sorte que le menu reste toujours visible.

== Les pages du site

#table(
  columns: (auto, 1fr),
  inset: 5pt,
  stroke: 0.5pt + luma(180),
  fill: (_, y) => if y == 0 { rgb("#e6f0f4") },
  [*Page*], [*Contenu*],
  [Accueil], [Biographie et lien vers mon compte GitHub],
  [Parcours], [Formation en cours et diplômes obtenus, avec leurs images],
  [Compétences], [Langages, frameworks, SGBD, systèmes et outils],
  [Stages et expériences], [Emploi, travaux freelance et stage],
  [Événements et formations], [Participation à des événements et formations],
  [Matières], [Matières étudiées, regroupées par domaine],
  [Projets], [Projets professionnels, avec des images],
  [Passions], [Passions et qualités],
  [Quiz], [12 questions sur les bases du web, avec note et correction],
  [Contact], [Formulaire d'envoi d'un email],
  [Témoignage IIT], [Mon témoignage sur l'institut],
)

== Techniques utilisées

- *Balises sémantiques :* `header`, `nav`, `main`, `section`, `article`, `aside`, `footer`, `figure`, `figcaption` et `blockquote`.
- *CSS :* une feuille commune (`style/style.css`) liée à toutes les pages, complétée par des feuilles propres à certaines pages, avec des classes et des identifiants.
- *JavaScript :* `quiz.js` calcule la note et affiche les réponses correctes ; `menu.js` met en évidence l'onglet ouvert.
- *Formulaires :* le quiz utilise des boutons radio ; le contact utilise `mailto:`, qui ouvre le logiciel de messagerie du visiteur.

#pagebreak()

= Arborescence du projet

#block(fill: luma(246), inset: 12pt, radius: 4pt, width: 100%)[
  #set text(size: 9pt)
  ```
  projet/
  ├── index.html               titre, menu et iframe
  ├── pages/                   une page HTML par onglet
  │   ├── accueil.html
  │   ├── parcours.html
  │   ├── competences.html
  │   ├── stages.html
  │   ├── evenements.html
  │   ├── matieres.html
  │   ├── projets.html
  │   ├── passions.html
  │   ├── quiz.html
  │   ├── contact.html
  │   └── temoignage.html
  ├── style/                   feuilles de style
  │   ├── style.css            commune à toutes les pages
  │   ├── index.css            barre latérale et iframe
  │   ├── etiquettes.css       étiquettes (matières, projets...)
  │   ├── formulaire.css       champs et boutons
  │   ├── accueil.css
  │   ├── parcours.css
  │   ├── competences.css
  │   ├── stages.css
  │   ├── projets.css
  │   ├── passions.css
  │   ├── quiz.css
  │   └── temoignage.css
  ├── js/
  │   ├── menu.js              onglet actif
  │   └── quiz.js              correction du quiz
  └── assets/                  images
      ├── diplomes/            bac.jpg, licence.jpg
      ├── game_dev/            metallic_sway.png, metallic_sway2.png,
      │                        metallic_sway_concept.jpg
      ├── modeling/            blender_viewport.png, render.png, render.jpg
      └── software/            seven_erp.png, seven_logo.png, hestia_logo.png
          ├── caisse/          entites.png, transactions.png
          ├── jim/             accueil.png, articles.png
          └── k9/              logo.png, boitier_3d.png, concept.jpg, schema.png
  ```
]

#pagebreak()

= Captures d'écran

#capture("accueil", [La page d'accueil : titre, menu et biographie])
#capture("competences", [La page des compétences])

#pagebreak()

#capture("matieres", [Les matières étudiées])
#capture("projets", [Les projets professionnels])

#pagebreak()

#capture("quiz", [Le quiz après validation : la note et les réponses correctes])
#capture("contact", [Le formulaire de contact])
