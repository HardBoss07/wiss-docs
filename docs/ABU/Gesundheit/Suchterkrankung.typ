#let c-primary = rgb("#1D63DC")
#let c-dark = rgb("#1E242B")
#let c-orange = rgb("#D97706")
#let c-red = rgb("#DC2626")
#let c-track = rgb("#E5E7EB")
#let c-surface = rgb("#F8FAFC")
#let c-border = rgb("#CBD5E1")
#let c-muted = rgb("#475569")

#let quellen = bytes(
  "
nutt2010:
  type: article
  title: 'Drug harms in the UK: a multicriteria decision analysis'
  author: ['Nutt, David J.', 'King, Leslie A.', 'Phillips, Lawrence D.']
  date: 2010
  parent:
    type: periodical
    title: The Lancet
    volume: 376
    issue: 9752
  page-range: 1558-1565
  serial-number:
    doi: 10.1016/S0140-6736(10)61462-6

volkow2016:
  type: article
  title: Neurobiologic Advances from the Brain Disease Model of Addiction
  author: ['Volkow, Nora D.', 'Koob, George F.', 'McLellan, A. Thomas']
  date: 2016
  parent:
    type: periodical
    title: New England Journal of Medicine
    volume: 374
    issue: 4
  page-range: 363-371
  serial-number:
    doi: 10.1056/NEJMra1511480

hughes2010:
  type: article
  title: 'What Can We Learn From The Portuguese Decriminalization of Illicit Drugs?'
  author: ['Hughes, Caitlin Elizabeth', 'Stevens, Alex']
  date: 2010
  parent:
    type: periodical
    title: The British Journal of Criminology
    volume: 50
    issue: 6
  page-range: 999-1022
  serial-number:
    doi: 10.1093/bjc/azq038

who-tobacco:
  type: report
  title: WHO global report on trends in prevalence of tobacco use 2000-2030
  author: World Health Organization
  publisher: World Health Organization
  location: Geneva
  date: 2024

who-alcohol:
  type: report
  title: Global status report on alcohol and health and treatment of substance use disorders
  author: World Health Organization
  publisher: World Health Organization
  location: Geneva
  date: 2024

who-gambling:
  type: report
  title: 'Gambling: Fact Sheet'
  author: World Health Organization
  publisher: World Health Organization
  location: Geneva
  date: 2024

who-icd11:
  type: reference
  title: International Classification of Diseases, Eleventh Revision (ICD-11)
  author: World Health Organization
  publisher: World Health Organization
  date: 2022

gbd2019:
  type: article
  title: Global burden of 369 diseases and injuries in 204 countries and territories, 1990-2019
  author: [{ name: 'GBD 2019 Diseases & Injuries Collaborators' }]
  date: 2020
  parent:
    type: periodical
    title: The Lancet
    volume: 396
    issue: 10258
  page-range: 1204-1222
",
)

#set page(
  paper: "a4",
  margin: (top: 13mm, bottom: 13.5mm, left: 14mm, right: 14mm),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 7.5pt, fill: c-muted)
      #grid(
        columns: (1fr, 1fr),
        align: (left, right),
        [*Suchterkrankung:* Infoblatt], [Neurobiologie & Epidemiologie],
      )
      #v(-4pt)
      #line(length: 100%, stroke: 0.4pt + c-border)
    ]
  },
  footer: context {
    set text(size: 7.5pt, fill: c-muted)
    line(length: 100%, stroke: 0.4pt + c-border)
    v(-4pt)
    grid(
      columns: (1fr, 1fr),
      align: (left, right),
      [Infoblatt Suchterkrankung | Matteo Bosshard], [Seite #counter(page).display("1 von 1", both: true)],
    )
  },
)

#set text(
  font: "Roboto",
  size: 8.8pt,
  fill: c-dark,
  lang: "de",
)
#set par(leading: 0.62em, justify: false)

#let section-header(num, title, subtitle: none, above: 15pt, below: 7pt) = block(
  width: 100%,
  breakable: false,
  above: above,
  below: below,
  [
    #grid(
      columns: (auto, 1fr),
      gutter: 6pt,
      align: horizon,
      box(
        fill: c-primary,
        inset: (x: 5pt, y: 2.5pt),
        text(fill: white, weight: "bold", size: 8pt, num),
      ),
      text(size: 10.6pt, weight: "bold", fill: c-dark, title),
    )
    #if subtitle != none [
      #v(2.5pt)
      #text(size: 7.8pt, fill: c-muted, subtitle)
    ]
  ],
)

#let info-card(title: none, accent: c-primary, fill: c-surface, body) = block(
  width: 100%,
  breakable: false,
  fill: fill,
  stroke: (left: 2.5pt + accent, rest: 0.5pt + c-border),
  inset: (x: 8pt, y: 6pt),
  [
    #set list(indent: 4pt, body-indent: 5pt, spacing: 3.8pt)
    #set text(size: 7.8pt)
    #if title != none [
      #text(weight: "bold", size: 8.5pt, fill: accent, title)
      #v(3pt)
    ]
    #body
  ],
)

#let step-card(num, title, desc) = block(
  width: 100%,
  breakable: false,
  fill: c-surface,
  stroke: 0.5pt + c-border,
  inset: (x: 8pt, y: 8pt),
  [
    #text(weight: "bold", size: 8.5pt, fill: c-primary, [#num. #title])
    #v(3pt)
    #text(size: 7.9pt, fill: c-muted, desc)
  ],
)

#let stat-bar(label, value-text, ratio, color: c-primary) = grid(
  columns: (37%, 1fr, 23%),
  gutter: 8pt,
  align: (left + horizon, horizon, right + horizon),
  text(size: 8.1pt, weight: "medium", fill: c-dark, label),
  block(
    width: 100%,
    height: 8pt,
    fill: c-track,
    clip: true,
    grid(
      columns: (ratio, 1fr),
      rect(width: 100%, height: 8pt, fill: color, stroke: none), [],
    ),
  ),
  text(size: 8.1pt, weight: "bold", fill: color, value-text),
)

#let stacked-harm-bar(substance, user-pts, other-pts, max-pts: 80) = {
  let total = user-pts + other-pts
  let user-ratio = (user-pts / max-pts) * 100%
  let other-ratio = (other-pts / max-pts) * 100%
  grid(
    columns: (21%, 1fr, 7%),
    gutter: 8pt,
    align: (left + horizon, horizon, right + horizon),
    text(size: 7.7pt, weight: "medium", fill: c-dark, substance),
    block(
      width: 100%,
      height: 7pt,
      fill: c-track,
      clip: true,
      grid(
        columns: (user-ratio, other-ratio, 1fr),
        rect(width: 100%, height: 7pt, fill: c-primary, stroke: none),
        rect(width: 100%, height: 7pt, fill: c-orange, stroke: none),
        [],
      ),
    ),
    text(size: 7.7pt, weight: "bold", fill: c-dark, str(total)),
  )
}

#let callout(title: none, accent: c-primary, body) = block(
  width: 100%,
  breakable: false,
  fill: accent.lighten(92%),
  stroke: 0.6pt + accent.lighten(40%),
  inset: (x: 8.5pt, y: 5.5pt),
  [
    #if title != none [
      #text(weight: "bold", size: 8pt, fill: accent, title + [: ])
    ]
    #text(size: 8pt, fill: c-dark, body)
  ],
)

#block(
  width: 100%,
  below: 8pt,
  [
    #text(size: 16pt, weight: "bold", fill: c-dark)[Suchterkrankung: Infoblatt]
    #v(2pt)
    #text(
      size: 8.8pt,
      fill: c-muted,
    )[Was im Gehirn passiert, was die Fakten sagen und welche Denkfehler sich hartnäckig halten.]
    #v(6pt)
    #line(length: 100%, stroke: 1pt + c-primary)
  ],
)

#section-header("1", "Was macht einen Konsum zur Sucht?", above: 6pt, below: 8pt)
Medizinisch definiert sich eine Sucht nicht über die reine Konsummenge, sondern über den *Kontrollverlust* und den *Zwang zum Weiterkonsum trotz nachweislich negativer Folgen* @volkow2016. Drei Kernsymptome kennzeichnen eine Abhängigkeit:
#v(5pt)
#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 8pt,
  step-card(
    "1",
    "Craving",
    "Unkontrollierbares, starkes Verlangen nach dem auslösenden Reiz, oft ausgelöst durch Umweltreize oder Stress.",
  ),
  step-card(
    "2",
    "Toleranz",
    "Steigende Dosis bzw. Intensität ist nötig, um dieselbe Wirkung zu erzielen, da sich das Gehirn anpasst.",
  ),
  step-card(
    "3",
    "Entzug",
    "Körperliche oder psychische Gegenreaktionen wie Unruhe, Zittern oder Reizbarkeit beim Absetzen.",
  ),
)

#section-header(
  "2",
  "Neurobiologie: Warum das Gehirn umlernt",
  subtitle: "Maximale Dopamin-Ausschüttung im Belohnungszentrum im Vergleich zum Ruheniveau (100 %):",
  above: 14pt,
  below: 8pt,
)
#block(
  width: 100%,
  breakable: false,
  stroke: 0.5pt + c-border,
  inset: 9pt,
  [
    #stack(
      dir: ttb,
      spacing: 6.5pt,
      stat-bar("Ruhezustand (Normalwert)", "100 %", 28%, color: c-dark),
      stat-bar("Gutes Essen oder Sport", "~150 %", 42%, color: c-primary),
      stat-bar("Alkohol oder Nikotin", "~220 %", 62%, color: c-orange),
      stat-bar("Kokain oder Amphetamine", ">350 %", 96%, color: c-red),
    )
    #v(7pt)
    #callout(title: "Neurobiologische Folge", accent: c-primary)[
      Durch die unnatürlich hohe Dopamin-Flut reduziert das Gehirn eigene Dopamin-Rezeptoren (Downregulation). Normale Alltagsreize reichen nicht mehr aus, um Freude oder Motivation auszulösen @volkow2016.
    ]
  ],
)

#section-header("3", "Stoffgebundene Süchte vs. Verhaltenssüchte", above: 14pt, below: 8pt)
#grid(
  columns: (1fr, 1fr),
  gutter: 8pt,
  info-card(title: "Stoffgebundene Abhängigkeit", accent: c-primary)[
    - *Wirkprinzip:* Eine chemische Substanz wird von aussen zugeführt und greift direkt in Neurotransmitter-Systeme ein.
    - *Beispiele:* Alkohol, Nikotin, Schmerzmittel (Opioide), Kokain.
    - *Besonderheit:* Verursacht oft direkte körperliche Organschäden und akute physische Entzugssymptome.
  ],
  info-card(title: "Nicht-stoffgebundene Sucht", accent: c-orange)[
    - *Wirkprinzip:* Ein spezifisches Verhalten löst eine starke körpereigene Dopamin-Flut aus.
    - *Anerkannt (ICD-11):* Glücksspielsucht und Computerspielsucht (_Gaming Disorder_) @who-icd11.
    - *Besonderheit:* Zeigt dieselben neuronalen Veränderungsmuster im Belohnungssystem wie Substanzen.
  ],
)

#section-header(
  "4",
  "Schadenspotenzial: Eigenschaden vs. Fremdschaden",
  subtitle: "Multikriterielle Bewertung nach 16 Kriterien (0-100 Punkte, Skala: 80 Punkte = volle Breite):",
  above: 14pt,
  below: 8pt,
)
#block(
  width: 100%,
  breakable: false,
  stroke: 0.5pt + c-border,
  inset: 8pt,
  [
    #grid(
      columns: (1fr, 1fr),
      gutter: 8pt,
      [
        #text(size: 7.6pt, weight: "bold", fill: c-primary)[1. Eigenschaden (Konsument):]
        #text(
          size: 7.4pt,
          fill: c-muted,
        )[ Sterblichkeit, Organschäden, Abhängigkeitspotenzial, Verlust von Arbeit/Beziehungen.]
      ],
      [
        #text(size: 7.6pt, weight: "bold", fill: c-orange)[2. Fremdschaden (Umfeld):]
        #text(
          size: 7.4pt,
          fill: c-muted,
        )[ Gewalt, Unfälle, familiäre Belastung, Kriminalität, volkswirtschaftliche Kosten.]
      ],
    )
    #v(5pt)
    #stack(
      dir: ttb,
      spacing: 3pt,
      stacked-harm-bar("Alkohol", 26, 46),
      stacked-harm-bar("Heroin", 34, 21),
      stacked-harm-bar("Crack-Kokain", 37, 17),
      stacked-harm-bar("Methamphetamin", 32, 1),
      stacked-harm-bar("Kokain", 19, 8),
      stacked-harm-bar("Tabak", 17, 9),
      stacked-harm-bar("Amphetamin", 17, 6),
      stacked-harm-bar("Cannabis", 11, 9),
      stacked-harm-bar("Ketamin", 12, 3),
      stacked-harm-bar("Steroide", 8, 2),
      stacked-harm-bar("MDMA", 8, 1),
      stacked-harm-bar("LSD", 6, 1),
    )
    #v(3pt)
    #text(size: 7.2pt, fill: c-muted)[
      Bewertungswerte gemäss multikriterieller Entscheidungsanalyse im Vereinigten Königreich @nutt2010.
    ]
  ],
)

#pagebreak()

#section-header(
  "5",
  "Globale Verbreitung: Echte Zahlen",
  subtitle: "Anteil an der erwachsenen Weltbevölkerung mit regelmässigem Konsum oder Abhängigkeit (Skala: 20 % = volle Breite):",
  above: 2pt,
  below: 5pt,
)
#block(
  width: 100%,
  breakable: false,
  stroke: 0.5pt + c-border,
  inset: 7pt,
  [
    #stack(
      dir: ttb,
      spacing: 4.5pt,
      stat-bar("Täglicher Tabak- und Nikotinkonsum", "15,2 % (~1,25 Mrd.)", 76%, color: c-primary),
      stat-bar("Diagnostizierte Alkoholabhängigkeit", "3,7 % (~209 Mio.)", 18.5%, color: c-dark),
      stat-bar("Glücksspielsucht (Wetten, Casinos)", "1,2 % (~80 Mio.)", 6%, color: c-orange),
      stat-bar("Abhängigkeit von illegalen Substanzen", "0,8 % (~64 Mio.)", 4%, color: c-red),
    )
    #v(5pt)
    #callout(title: "Einordnung", accent: c-primary)[
      Legale Substanzen wie Tabak und Alkohol betreffen weltweit ein Vielfaches mehr Menschen als alle illegalen Substanzen zusammen (v.a. Opioide, Kokain und Cannabis) @who-tobacco @who-alcohol @who-gambling @gbd2019.
    ]
  ],
)

#section-header("6", "Zehn verbreitete Missverständnisse", above: 6.5pt, below: 5pt)
#{
  set par(leading: 0.5em)
  table(
    columns: (41%, 59%),
    inset: (x: 6pt, y: 2.8pt),
    stroke: 0.5pt + c-border,
    fill: (x, y) => if y == 0 { c-primary } else if calc.odd(y) { c-surface } else { white },
    table.header(
      text(fill: white, weight: "bold", size: 7.7pt)[Typische Annahme],
      text(fill: white, weight: "bold", size: 7.7pt)[Wissenschaftlicher Befund],
    ),
    text(size: 7.3pt, style: "italic")[„Sucht ist ein moralisches Versagen oder mangelnde Willensstärke.“],
    text(
      size: 7.3pt,
    )[Substanzgebrauchsstörungen sind chronische Erkrankungen, die Hirnschaltkreise für Belohnung, Stress und Selbstkontrolle verändern @volkow2016.],

    text(size: 7.3pt, style: "italic")[„Betroffene müssen erst ganz unten ankommen, bevor Therapie wirkt.“],
    text(
      size: 7.3pt,
    )[Frühe Interventionen erzielen bessere Ergebnisse. Abzuwarten erhöht das Risiko schwerer Gesundheitsschäden und tödlicher Überdosen @who-alcohol.],

    text(size: 7.3pt, style: "italic")[„Ein Rückfall bedeutet, dass die Behandlung gescheitert ist.“],
    text(
      size: 7.3pt,
    )[Rückfälle sind ein häufiger Teil der Genesung, ähnlich wie Schübe bei Diabetes oder Bluthochdruck, und zeigen Anpassungsbedarf im Therapieplan an @volkow2016.],

    text(size: 7.3pt, style: "italic")[„Medikamente ersetzen nur eine Droge durch eine andere.“],
    text(
      size: 7.3pt,
    )[Evidenzbasierte Mittel wie Methadon oder Buprenorphin stabilisieren die Hirnchemie, senken Craving, verhindern Überdosen und ermöglichen einen normalen Alltag @who-alcohol.],

    text(size: 7.3pt, style: "italic")[„Verschriebene Medikamente sind grundsätzlich sicher.“],
    text(
      size: 7.3pt,
    )[Opioide, Stimulanzien und Beruhigungsmittel bergen bei Missbrauch oder fehlender Kontrolle hohe Risiken für Abhängigkeit, Überdosierung und Wechselwirkungen @who-alcohol.],

    text(size: 7.3pt, style: "italic")[„Ein körperlicher Entzug allein heilt die Sucht.“],
    text(
      size: 7.3pt,
    )[Entgiftung bewältigt nur den akuten physischen Entzug als ersten Schritt; langfristige Genesung erfordert Verhaltenstherapie, Medikamente oder Nachsorge @volkow2016.],

    text(size: 7.3pt, style: "italic")[„Sucht betrifft nur bestimmte soziale Schichten.“],
    text(
      size: 7.3pt,
    )[Abhängigkeit tritt in allen Alters-, Einkommens- und Bildungsgruppen auf und entsteht aus dem Zusammenspiel von Genetik, Umfeld und Traumata @volkow2016.],

    text(size: 7.3pt, style: "italic")[„Körperliche Abhängigkeit und Sucht sind dasselbe.“],
    text(
      size: 7.3pt,
    )[Körperliche Abhängigkeit ist eine physiologische Anpassung mit Entzug beim Absetzen; Sucht bezeichnet zwanghaften Konsum trotz schwerer Schäden @volkow2016.],

    text(size: 7.3pt, style: "italic")[„Therapie unter Druck wirkt nie, solange niemand bereit ist.“],
    text(
      size: 7.3pt,
    )[Therapieerfolge bei Personen, die auf rechtlichen, familiären oder beruflichen Druck hin behandelt werden, sind oft vergleichbar mit freiwilligen Therapien @who-alcohol.],

    text(size: 7.3pt, style: "italic")[„Cannabis oder Alkohol verursachen keine schweren Suchterkrankungen.“],
    text(
      size: 7.3pt,
    )[Beide Substanzen können zu klinisch relevanter Abhängigkeit, kognitiven Einbussen, Entzugssyndromen sowie langfristigen Organ- und psychischen Schäden führen @nutt2010 @who-alcohol.],
  )
}

#section-header("7", "Krankheit statt Strafdelikt: Folgen der Stigmatisierung", above: 6.5pt, below: 5pt)
#grid(
  columns: (1fr, 1fr),
  gutter: 8pt,
  info-card(title: "Kriminalisierung & Ausgrenzung", accent: c-red)[
    - *Behandlungsbarriere:* Angst vor Strafverfolgung und Scham verzögern medizinische Hilfe.
    - *Unkontrollierte Risiken:* Verbotene Märkte erhöhen Überdosierungen durch unbekannte Reinheit.
    - *Kein Abschreckungseffekt:* Repression senkt nachweislich weder Konsum noch Rückfallquoten @hughes2010.
  ],
  info-card(title: "Entstigmatisierung & Regulierung", accent: c-primary)[
    - *Medizinischer Fokus:* Behandlung als chronische Erkrankung mit genetischen Risikofaktoren.
    - *Schadensminderung:* Kontrollierte Abgabe und Drug-Checking senken Todesfälle messbar.
    - *Praxisbeleg Portugal:* Seit der Entkriminalisierung 2001 deutlich weniger Überdosen und Infektionen @hughes2010.
  ],
)

#section-header("8", "Risikofaktoren & Wege aus der Sucht", above: 6.5pt, below: 5pt)
#grid(
  columns: (1fr, 1fr),
  gutter: 8pt,
  info-card(title: "Warum Menschen abhängig werden", accent: c-orange)[
    - *Biologie & Genetik:* Rund 40 bis 60 % des Suchtrisikos sind genetisch mitbedingt @volkow2016.
    - *Früher Konsum:* Das Jugendgehirn reagiert besonders empfindlich auf starke Dopamin-Reize @volkow2016.
    - *Psychische Belastung:* Chronischer Stress, Traumata oder Depressionen erhöhen die Verwundbarkeit.
  ],
  info-card(title: "Behandlung & Prävention", accent: c-primary)[
    - *Multimodale Therapie:* Kombination aus Psychotherapie, Selbsthilfegruppen und Medikamenten @who-alcohol.
    - *Rückfallprävention:* Auslöser erkennen und neue Bewältigungsstrategien im Alltag verankern.
    - *Frühe Unterstützung:* Niedrigschwellige Fachstellen verbessern die langfristige Prognose deutlich.
  ],
)

#callout(title: "Kernaussage", accent: c-primary)[
  Sucht ist eine erlernte Veränderung im Belohnungssystem des Gehirns. Sie entsteht aus dem Zusammenspiel von Biologie, Reiz und Umfeld und lässt sich medizinisch sowie psychologisch wirksam behandeln.
]

#section-header("9", "Quellenverzeichnis", above: 5.5pt, below: 4pt)
#show bibliography: set text(size: 6.2pt, fill: c-muted)
#show bibliography: set par(leading: 0.36em)
#show bibliography: set block(spacing: 2pt)
#bibliography(quellen, title: none, style: "american-medical-association", full: true)
