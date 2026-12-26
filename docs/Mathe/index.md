# Mathe

# Semester 1

## Lernziele für 17.04.2026

- Mengenlehre
  - Mit Python lösen
  - Multiple Choice auch

## Lektionen

| Datum      | Thema             | Notizen       |
| ---------- | ----------------- | ------------- |
| 2026-02-20 | Jupyter Lab Intro | Keine Notizen |
| 2026-02-27 | Python Intro      | Keine Notizen |
| 2026-03-06 | Python Intro      | Keine Notizen |

## Notizen vom 29.05.2026

[Link zum Skript](./python/funktionen/tag-1.py) [Link zum Skript](./python/funktionen/tag-2.py)

Überprüfung ob der Punkt P auf der Funtion liegt:

- Funktion: $y = 2x + 5$
- Punkt: $P(1\vert{}3)$

Lösen durch einsetzen:

$$
3 = 2 \cdot 1 + 5 \\ 3 = 2 + 5 \\ 3 = 7 \\ \Rightarrow Falsch: 3 \neq 7
$$

$P(1\vert{}?), Q(?\vert{}2)$ sollen auf $g : y = 2x + 1$ liegen.

$$
y = 2 \cdot 1 + 1 \\ y = 2 + 1 \\ y = 3 \\ \Rightarrow P(1\vert{}3)
$$

$$
2 = 2x + 1 \\ 1 = 2x \\ 0.5 = x \\ \Rightarrow Q(0.5\vert{}2)
$$

Funktion: $y = 2x - 1$ Gesucht: $x$ wo $y = 0$

$$
0 = 2x -1 \\ 1 = 2x \\ 0.5 = x
$$

Lineare Gleichungssysteme:

$$
f(x) = 3x + 5 \\ g(x) = 2x - 4 \\ 3x + 5 = 2x - 4 \\ 3x - 2x = -4 - 5 \\ x = -9
$$

Einsetzen in f:

$$
y = f(-9) = (3 \cdot -9) + 5 \\ y = -27 + 5 \\ y = -22
$$

Schnittpunkt von $f$ und $g$: $S(-9\vert{}-22)$

## Notizen vom 05.06.2026

[Link zum Skript](./python/funktionen/tag-3.py)

Generelle Quadratische Funktion: $y = ax^2 + bx + c$

Generelle Lösungsformel (Mitternachtsformel):

$$
x_{1,2}=\frac{-b\pm\sqrt{b^2-4ac}}{2a}
$$

$a$ beschreibt die Öffnung und Streckung der Parabel $b$ beschreibt die Steigung im $y$-Achsenabschnitt $c$ beschreibt den $y$-Achsenabschnitt

### Die wichtigsten Punkte und wie sie berechnet werden:

- **Schnittpunkt mit der** $y$**-Achse** Wird berechnet, indem man $x = 0$ in die Funktion einsetzt. Der Punkt lautet immer:

$$
S_y(0 \ \vert{} \ c)
$$

- **Nullstellen (Schnittpunkte mit der** $x$**-Achse)** Werden berechnet, indem man die Funktion gleich Null setzt ($y = 0$). Man löst die Gleichung mit der **Mitternachtsformel**:

$$
x_{1,2} = \frac{-b \pm \sqrt{b^2 - 4ac}}{2a}
$$

- **Scheitelpunkt (Extremwert der Parabel)** Der höchste oder tiefste Punkt $S(x_s \ \vert{} \ y_s)$ lässt sich direkt aus den Koeffizienten berechnen:

$$
x_s = -\frac{b}{2a}
$$

$$
y_s = c - \frac{b^2}{4a}
$$

## Notizen vom 12.06.2026

[Link zum Skript](./python/funktionen/tag-4.py)

$$
y=2x^2-3x-4
$$

1. $a=2$, $b=-3$, $d=-4$
2. Schnittpunkt mit der $Y$-Achse ist $= d$ also $-4$
3. Schnittpunkt mit der $X$-Achse:

   $$
   x_{1,2}=\frac{-b\pm\sqrt{b^2-4ac}}{2a}
   $$

   $$
   x_{1,2}=\frac{-(-3)\pm\sqrt{(-3)^2-4\cdot2\cdot(-4)}}{2\cdot2}
   $$

   $$
   x_{1,2}=\frac{3\pm\sqrt{9+32}}{4}
   $$

   $$
   x_{1,2}=\frac{3\pm\sqrt{41}}{4}
   $$

   $$
   x_1=\frac{3-\sqrt{41}}{4}
   $$

   $$
   x_2=\frac{3+\sqrt{41}}{4}
   $$

$$
N_1\left(\frac{3 + \sqrt{41}}{4} \;\middle\vert{}\; 0\right)
$$

$$
N_2\left(\frac{3 - \sqrt{41}}{4} \;\middle\vert{}\; 0\right)
$$

$N_1(2.35 \mid 0)$ (nur wenn man die Wurzel auflöst) $N_2(-0.85 \mid 0)$ (nur wenn man die Wurzel auflöst)

Ich habe 2 Funktionen:

- $y=x^2+2x$
- $y=2x+4$Um die Schnittpunkte zweier Funktionen zu berechnen, setzt man die beiden Funktionsgleichungen **gleich**. Das bedeutet, wir suchen die Punkte, an denen beide $Y$-Werte für dasselbe $X$ identisch sind.

Hier ist der Schritt-für-Schritt-Weg:

### 1. Gleichungen gleichsetzen

$$
x^2 + 2x = 2x + 4
$$

### 2. Gleichung nach null auflösen

Wir bringen alle Terme auf die linke Seite, indem wir auf beiden Seiten $2x$ und $4$ subtrahieren:

$$
x^2 + 2x - 2x - 4 = 0
$$

Da sich $+2x$ und $-2x$ genau aufheben, vereinfacht sich die Gleichung zu:

$$
x^2 - 4 = 0
$$

### 3. $X$-Werte berechnen

Diese Gleichung können wir direkt durch Umstellen lösen (oder alternativ über die dritte binomische Formel):

$$
x^2 = 4
$$

Wenn wir nun die Wurzel ziehen, erhalten wir zwei Lösungen (eine positive und eine negative):

- $x_1 = 2$
- $x_2 = -2$

### 4. Zugehörige $Y$-Werte berechnen

Um die vollständigen Koordinaten der Schnittpunkte zu erhalten, setzen wir die $X$-Werte in **eine der beiden ursprünglichen Gleichungen** ein. Die lineare Gleichung ($y = 2x + 4$) ist dafür meistens etwas einfacher:

- **Für** $x_1 = 2$**:**

$$
y_1 = 2 \cdot (2) + 4 = 4 + 4 = 8
$$

$\rightarrow$ Erster Schnittpunkt: $S_1(2 \mid 8)$

- **Für** $x_2 = -2$**:**

$$
y_2 = 2 \cdot (-2) + 4 = -4 + 4 = 0
$$

$\rightarrow$ Zweiter Schnittpunkt: $S_2(-2 \mid 0)$

### Ergebnis

Die beiden Funktionen schneiden sich in den Punkten $S_1(2 \mid 8)$ und $S_2(-2 \mid 0)$.

## Notizen vom 26.06.2026

[Link zum Skript](./python/funktionen/tag-5.py)

In der Mathematik betrachten wir eine Funktion $f: A \to B$, wobei $A$ die Definitionsmenge und $B$ die Wertemenge ist.

### 1. Injektivität (Eindeutigkeit)

Eine Funktion ist **injektiv**, wenn jedem Element aus der Zielmenge $B$ **höchstens ein** Element aus der Definitionsmenge $A$ zugeordnet wird.

- **Logik:** Wenn $f(x_1) = f(x_2)$, dann muss $x_1 = x_2$ gelten.
- **Visuell:** Kein "y-Wert" wird von zwei verschiedenen "x-Werten" getroffen (keine horizontalen Linien schneiden den Graphen mehr als einmal).

### 2. Surjektivität (Vollständigkeit)

Eine Funktion ist **surjektiv**, wenn jedes Element aus der Zielmenge $B$ **mindestens einmal** als Funktionswert erreicht wird.

- **Logik:** Für jedes $y \in B$ gibt es mindestens ein $x \in A$ mit $f(x) = y$.
- **Visuell:** Der gesamte Bereich der Zielmenge $B$ wird abgedeckt; es gibt keine "leeren" Stellen in der Zielmenge.

### 3. Bijektivität (Eindeutige Umkehrbarkeit)

Eine Funktion ist **bijektiv**, wenn sie **sowohl injektiv als auch surjektiv** ist.

- **Logik:** Jedem Element aus $A$ wird genau ein Element aus $B$ zugeordnet und umgekehrt. Es besteht eine perfekte "Eins-zu-Eins-Beziehung".
- **Konsequenz:** Nur bijektive Funktionen besitzen eine eindeutige Umkehrfunktion $f^{-1}$.

| Funktion      | Injektiv | Surjektiv | Bijektiv |
| ------------- | -------- | --------- | -------- |
| $y = x + 1$   | Ja       | Ja        | Ja       |
| $y = 5$       | Nein     | Nein      | Nein     |
| $y = x^2$     | Nein     | Nein      | Nein     |
| $y = x^3$     | Ja       | Ja        | Ja       |
| $y = \sin(x)$ | Nein     | Nein      | Nein     |

# Semester 2

am anfang einfach vieles über boolean algebra

## Notizen vom 11.09.2026

**Zahlensysteme**

Was wir können müssen:

- bin
- dec
- hex
- duo
- oct diese alle in einander umwandeln

binäre addition durchführen mit carry bitwise operatiors wie and or xor usw verstehen und anwenden wissen, wie negative zahlen im computer mithile des zweierkomplements dargestellt werden subtraktion durch umwandlung in zweierkomplement-addition lösen

```text
0b01011100 = 92
0b00100111 = 39
0b11100001 = 225
```

## Notizen vom 18.09.2026

## Notizen vom 25.09.2026

### Binäraddition

```text
  01001101
+ 00110011
----------
  10000000
```

```text
  11000101
+ 10011000
----------
 101011101
```

### Subtraktion mit Zweierkomplement

1. 1100 - 1001
   - Zweierkomplement von 1001: 0110 + 1 = 0111

```text
  1100
+ 0111
------
(1)0011  =>  0011
```

2. 10011110 - 01010100
   - Zweierkomplement von 01010100: 10101011 + 1 = 10101100

```text
  10011110
+ 10101100
----------
(1)01001010  =>  0100 1010
```

### Bitwise:

Gegeben: A = 10101100 B = 11110000

**Pos = Position von Links.**

| Pos | A   | B   | AND | OR  | XOR |
| --- | --- | --- | --- | --- | --- |
| 1   | 1   | 1   | 1   | 1   | 0   |
| 2   | 0   | 1   | 0   | 1   | 1   |
| 3   | 1   | 1   | 1   | 1   | 0   |
| 4   | 0   | 1   | 0   | 1   | 1   |
| 5   | 1   | 0   | 0   | 1   | 1   |
| 6   | 1   | 0   | 0   | 1   | 1   |
| 7   | 0   | 0   | 0   | 0   | 0   |
| 8   | 0   | 0   | 0   | 0   | 0   |

Lösung AND = 10100000

Lösung OR = 11111100

Lösung XOR = 01011100

### Dezimal zu Binär zu Bitwise

A: 5 = 0101 B: 3 = 0011

| Pos | A   | B   | XOR |
| --- | --- | --- | --- |
| 1   | 0   | 0   | 0   |
| 2   | 1   | 0   | 1   |
| 3   | 0   | 1   | 1   |
| 4   | 1   | 1   | 0   |

Lösung XOR in bin = 0110 Lösung XOR in dec = 6

A: 5 = 0101 B: 3 = 0011

| Pos | A   | B   | NAND |
| --- | --- | --- | ---- |
| 1   | 0   | 0   | 1    |
| 2   | 1   | 0   | 1    |
| 3   | 0   | 1   | 1    |
| 4   | 1   | 1   | 0    |

Lösung NAND in bin = 1110 Lösung NAND in dec = 14

## Notizen vom 30.10.2026

### Die Seiten im rechtwinkligen Dreieck

- **Hypotenuse (**$H$**):** Die längste Seite im rechtwinkligen Dreieck. Sie liegt immer direkt gegenüber dem rechten Winkel.
- **Ankathete (**$A$**):** Die Kathete, die am gewählten Winkel $\alpha$ anliegt (zusammen mit der Hypotenuse bildet sie diesen Winkel).
- **Gegenkathete (**$G$**):** Die Kathete, die dem gewählten Winkel $\alpha$ direkt gegenüberliegt.

### Die drei Grundfunktionen

$$
\sin(\alpha) = \frac{\text{Gegenkathete}}{\text{Hypotenuse}} = \frac{G}{H}
$$

$$
\cos(\alpha) = \frac{\text{Ankathete}}{\text{Hypotenuse}} = \frac{A}{H}
$$

$$
\tan(\alpha) = \frac{\text{Gegenkathete}}{\text{Ankathete}} = \frac{G}{A}
$$

**Eselsbrücke zum Merken:** $GAGA$ $H$ühner$H$of$A$G $\rightarrow$ Schreibst du die Buchstaben als Brüche untereinander, erhältst du genau die Reihenfolge für Sinus, Kosinus, Tangens und Kotangens:

$$
\frac{G}{H} \quad \frac{A}{H} \quad \frac{G}{A} \quad \frac{A}{G}
$$

### 1. Dreieck

```text
 |\
 |b\
 |  \
 |   \
e|    \f
 |     \
 |    a \
 L_______\
    d
```

#### Für Winkel $\alpha$ (unten rechts):

- **Gegenkathete:** $e$ (liegt gegenüber von $a$)
- **Ankathete:** $d$ (liegt an $a$ an)
- **Hypotenuse:** $f$

$$
\sin(a) = \frac{e}{f}
$$

$$
\cos(a) = \frac{d}{f}
$$

$$
\tan(a) = \frac{e}{d}
$$

#### Für Winkel $\beta$ (oben):

- **Gegenkathete:** $d$ (liegt gegenüber von $b$)
- **Ankathete:** $e$ (liegt an $b$ an)
- **Hypotenuse:** $f$

$$
\sin(b) = \frac{d}{f}
$$

$$
\cos(b) = \frac{e}{f}
$$

$$
\tan(b) = \frac{d}{e}
$$

### 2. Dreieck

```text
 |\
 |b\
 |  \
 |   \
l|    \n
 |     \
 |    a \
 L_______\
    m
```

#### Für Winkel $\alpha$ (unten rechts):

- **Gegenkathete:** $i$ (liegt gegenüber von $a$)
- **Ankathete:** $m$ (liegt an $a$ an)
- **Hypotenuse:** $n$

$$
\sin(a) = \frac{\text{Gegenkathete}}{\text{Hypotenuse}} = \frac{l}{n}
$$

$$
\cos(a) = \frac{\text{Ankathete}}{\text{Hypotenuse}} = \frac{m}{n}
$$

$$
\tan(a) = \frac{\text{Gegenkathete}}{\text{Ankathete}} = \frac{l}{m}
$$

#### Für Winkel $\beta$ (oben):

- **Gegenkathete:** $m$ (liegt gegenüber von $b$)
- **Ankathete:** $i$ (liegt an $b$ an)
- **Hypotenuse:** $n$

$$
\sin(b) = \frac{\text{Gegenkathete}}{\text{Hypotenuse}} = \frac{m}{n}
$$

$$
\cos(b) = \frac{\text{Ankathete}}{\text{Hypotenuse}} = \frac{l}{n}
$$

$$
\tan(b) = \frac{\text{Gegenkathete}}{\text{Ankathete}} = \frac{m}{l}
$$

## Notizen vom 20.11.2026

```python
import numpy as np

winkel_grad = np.random.uniform(0, 360, 5)

for deg in winkel_grad:
  rad = np.radians(deg)

  x = np.cos(rad)
  y = np.sin(rad)

  v = np.array([x, y])

  laenge = np.sqrt(v[0] ** 2 + v[1] ** 2)

  print(f"Winkel: {deg:6.2f}° | Vektor: [{v[0]:7.4f}, {v[1]:7.4f}] | Länge: {laenge:.10f}")
```

## Notizen vom 27.11.2026

Umrechnung des Vektors $\vec{a} = \begin{pmatrix} 1 \\ 4 \end{pmatrix}$ in Polarkoordinaten (mathematischer Standard: $0^\circ$ rechts, $90^\circ$ oben, gegen den Uhrzeigersinn):

$$
\vec{a} = \begin{pmatrix} r \\ \varphi \end{pmatrix} = \begin{pmatrix} \sqrt{1^2 + 4^2} \\ \arctan\left(\frac{4}{1}\right) \end{pmatrix} = \begin{pmatrix} \sqrt{17} \\ \arctan(4) \end{pmatrix} \approx \begin{pmatrix} 4{,}12 \\ 75{,}96^\circ \end{pmatrix}
$$

- **Radius / Länge (**$r$**):** $r = \sqrt{x^2 + y^2} = \sqrt{17} \approx 4{,}12$
- **Winkel (**$\varphi$**):** $\varphi = \arctan\left(\frac{y}{x}\right) = \arctan(4) \approx 75{,}96^\circ$ (liegt im 1. Quadranten, da $x > 0$ und $y > 0$)

In der linearen Algebra wird ein Punkt im 2D-Raum als Spaltenvektor ($2 \times 1$-Matrix) notiert. Mit `numpy` lässt sich das direkt abbilden:

```python
import numpy as np

# Punkt P(2, 1) als Spaltenvektor (2x1-Matrix) definieren
P = np.array([[2],
              [1]])

print("Punkt P in Matrix-Schreibweise:")
print(P)

# Anzahl der Dimensionen (Koordinatenachsen x und y)
print("Anzahl der Dimensionen:", P.shape[0])
```

Gegeben ist der Vektor:

$$
\vec{a} = \begin{pmatrix} 2 \\ -1 \\ 4 \end{pmatrix}
$$

1. **Betrag (Länge) des Vektors:**

$$
\vert{}\vec{a}\vert{} = \sqrt{2^2 + (-1)^2 + 4^2} = \sqrt{4 + 1 + 16} = \sqrt{21} \approx 4{,}58
$$

2. **Einheitsvektor** $\vec{a}_0$ **(bzw.** $\hat{a}$**):**

$$
\vec{a}_0 = \frac{1}{\vert{}\vec{a}\vert{}} \cdot \vec{a} = \frac{1}{\sqrt{21}} \begin{pmatrix} 2 \\ -1 \\ 4 \end{pmatrix} = \begin{pmatrix} \frac{2}{\sqrt{21}} \\ -\frac{1}{\sqrt{21}} \\ \frac{4}{\sqrt{21}} \end{pmatrix} \approx \begin{pmatrix} 0{,}44 \\ -0{,}22 \\ 0{,}87 \end{pmatrix}
$$

## Notizen vom 04.12.2026

[Link zum Skript](./python/trigonometrie/tag-3.py)

### Seite 1: Lernziele & Übersicht

- **Thema:** Serie 5 - Vektoren & Linearkombination (Kapitel 5-A)
- **Ziele:**
  - Vektoren formal beschreiben (geometrisch als Pfeile, algebraisch als geordnete Zahlenlisten / Arrays).
  - Grundlegende Operationen (Vektoraddition, Skalarmultiplikation) mathematisch und grafisch verstehen.
  - Linearkombinationen bilden, analysieren und mit NumPy / Matplotlib umsetzen.

### Seite 2: 1 Definition eines Vektors

- **Skalare Grössen:** Besitzen nur einen Wert (Betrag), aber keine Richtung (z.B. Temperatur: $18^\circ\text{C}$).
- **Vektorielle Grössen:** Besitzen einen Wert (Länge), eine Richtung und eine Orientierung (z.B. Geschwindigkeit: $250\text{ km/h}$ in eine bestimmte Flugrichtung).
- **Parallelverschiebung:** Zwei Vektoren sind mathematisch gleich, wenn sie die gleiche Länge und die gleiche Richtung/Orientierung haben - unabhängig davon, wo sie im Raum liegen.

#### 1.1 Merkmale eines eindeutig definierten Vektors

1. **Länge (Betrag / Wert)**
2. **Richtung (Wirkungslinie)**
3. **Orientierung (Richtungssinn / Pfeilspitze)**
4. **Angriffspunkt**

### Seite 3: Schreibweisen & wichtige Definitionen

- **Schreibweisen:**
  - Mit Anfangs- und Endpunkt: $\vec{PQ}$ oder $\vec{AB}$
  - Allgemein mit Kleinbuchstabe: $\vec{a}$
- **Gegenvektor:** $\vec{BA} = -\vec{AB}$ (gleiche Länge und Wirkungslinie, aber entgegengesetzte Orientierung).
- **Nullvektor:** $\vec{0}$ (Vektor mit der Länge $0$, geometrisch ein Punkt / Ursprung oder das Ergebnis einer geschlossenen Vektorkette).
- **Betrag eines Vektors:** Die Länge des Pfeils: $$\vert{}\vec{a}\vert{} = \sqrt{\vec{a} \cdot \vec{a}} = \sqrt{\vec{a}^2}$$

### Seite 4: Ortsvektor & Einheitsvektor

- **Ortsvektor:** Der Vektor $\vec{OA}$, der vom Ursprung $O$ direkt auf den Punkt $A$ zeigt. Kurzschreibweise: $\vec{a} = \vec{OA}$.
- **Einheitsvektor:** Ein Vektor der Länge $1$. In Richtung der Koordinatenachsen: $\vec{e}_x$ (bzw. $\vec{i}$), $\vec{e}_y$ (bzw. $\vec{j}$), $\vec{e}_z$ (bzw. $\vec{k}$).
- **Normierung eines beliebigen Vektors $\vec{v}$:** $$\vec{e}_v = \frac{1}{\vert{}\vec{v}\vert{}} \cdot \vec{v}$$
- **Beispiele:**
  - 2D-Vektor zum Punkt $P(4\vert{}3)$ mit Komponenten $a_x = 4$, $a_y = 3$.
  - 3D-Vektor zum Punkt $A(3, 2, 4)$.

### Seite 5: Python-Grundlagen für Vektoren

- **Visualisierung:** Vektoren werden mit `matplotlib` als Pfeile (`plt.quiver`) dargestellt.
- **Vektoren als Arrays:** In Python / `numpy` werden Vektoren als `np.array([...])` gespeichert.
- **Matrix-Schreibweise:** Als Spaltenvektor definiert (wichtig für spätere Vektor-Matrix-Multiplikationen).
- **Komponentenweise Addition:** Nur möglich, wenn beide Vektoren dieselbe Dimension (Anzahl Einträge) haben: $$\vec{v}_1 + \vec{v}_2 = \begin{pmatrix} v_{1x} + v_{2x} \\ v_{1y} + v_{2y} \end{pmatrix}$$

### Seite 6: Schreibweisen & Unterscheidung Vektor vs. Matrix

- **Spaltenvektor:** $\begin{pmatrix} x \\ y \end{pmatrix}$ vs. **Zeilenvektor:** $(x, y)$
- **Unterschied Vektor & Matrix:**
  - **Vektor:** Spezielle eindimensionale Matrix ($n \times 1$ oder $1 \times n$), z.B. $\vec{v} = \begin{pmatrix} 1 \\ 2 \\ 3 \end{pmatrix}$. Repräsentiert Datenpunkte, Richtungen oder Kräfte (z.B. Gewichtskraft $\vec{F}_G$, Hangabtriebskraft $\vec{F}_{G,\parallel}$).
  - **Matrix:** Rechteckige Anordnung mit $m$ Zeilen und $n$ Spalten ($m \times n$), z.B. $A = \begin{pmatrix} 1 & 2 & 3 \\ 4 & 5 & 6 \\ 7 & 8 & 9 \end{pmatrix}$. Repräsentiert lineare Gleichungssysteme oder Transformationen.

### Seite 7: 1.2 Darstellungsarten - Komponentenrichtungen

In der **Komponentendarstellung** werden Vektoren auf ein orthogonales (senkrecht aufeinanderstehendes) Koordinatensystem projiziert:

- **2D-Beispiel:** $\vec{a} = \begin{pmatrix} 2 \\ 3 \end{pmatrix}$ ($a_x = 2$, $a_y = 3$).
- **3D-Beispiel:** $\vec{a} = \begin{pmatrix} 5 \\ -3 \\ 4 \end{pmatrix}$, $\vec{b} = \begin{pmatrix} 5 \\ -3 \\ 0 \end{pmatrix}$.

### Seite 8: 1.2.2 Angabe in Polarkoordinaten

In Polarkoordinaten wird ein 2D-Vektor durch den **Radius (Länge) $r$** und den **Winkel $\varphi$** zur positiven $x$-Achse beschrieben:

- **Beispiel:** $\vec{a} = \begin{pmatrix} 1 \\ 4 \end{pmatrix}$
  - Radius: $r = \sqrt{x^2 + y^2} = \sqrt{1^2 + 4^2} = \sqrt{17} \approx 4{,}12$
  - Winkel (1. Quadrant): $\tan(\varphi) = \frac{y}{x} = \frac{4}{1} \implies \varphi = \arctan(4) \approx 75{,}96^\circ$
  - Ergebnis: $(r; \varphi) \approx (4{,}12; 75{,}96^\circ)$

### Seite 9: Python-Übung & Berechnungsbeispiel

#### Python-Übung: Punkt $P(2; 1)$ als Matrix & Dimensionen

```python
import numpy as np

v = np.array([[2], [1]])
print("v =", v)
print("Datentyp der Elemente:", v.dtype)
print("Anzahl der Dimensionen (ndim):", v.ndim)  # 2
print("Form des Arrays (shape):", v.shape)       # (2, 1)
```

#### Berechnungsbeispiel: Betrag & Einheitsvektor

Gegeben: $\vec{a} = \begin{pmatrix} 2 \\ -1 \\ 4 \end{pmatrix}$

- Betrag: $\vert{}\vec{a}\vert{} = \sqrt{2^2 + (-1)^2 + 4^2} = \sqrt{21} \approx 4{,}583$
- Einheitsvektor: $$\vec{e} = \frac{1}{4{,}583} \cdot \begin{pmatrix} 2 \\ -1 \\ 4 \end{pmatrix} \approx \begin{pmatrix} 0{,}436 \\ -0{,}218 \\ 0{,}873 \end{pmatrix}$$

### Seite 10: Python-Übung - Betrag und Einheitsvektor

Bestimmung von Betrag und Einheitsvektor für $\vec{a} = \begin{pmatrix} 1 \\ 3 \\ -2 \end{pmatrix}$:

```python
import math

a = [1, 3, -2]

# 1. Betrag (Länge)
betrag = math.sqrt(a[0]**2 + a[1]**2 + a[2]**2)

# 2. Einheitsvektor
einheitsvektor = [a[0]/betrag, a[1]/betrag, a[2]/betrag]

print("Vektor a:", a)
print("Betrag von a:", betrag)                   # 3.7416573867739413
print("Einheitsvektor von a:", einheitsvektor)
```

### Seite 11: 1.2.3 Dimensionen eines Vektors & Python-Übung

- Ein Vektor kann $n$ Dimensionen (Komponenten) haben - in der Mathematik/Informatik auch $n > 3$.
- **Euklidische Norm ($L_2$-Norm):** Verallgemeinerung des Satzes von Pythagoras: $$\vert{}\vec{v}\vert{} = \sqrt{x_1^2 + x_2^2 + \dots + x_n^2}$$

#### Python-Übung: Betrag von $v_2$, $v_3$ und $v_5$

```python
import numpy as np

def euclidean_norm(v):
    return np.sqrt(np.sum(v**2))

v2 = np.array([3, 4])
v3 = np.array([1, 2, 2])
v5 = np.array([1, -2, 3, 0, 4])

print("||v2|| =", euclidean_norm(v2))  # 5.0
print("||v3|| =", euclidean_norm(v3))  # 3.0
print("||v5|| =", euclidean_norm(v5))  # 5.477225575051661
```

### Seite 12: 1.2.4 Vektorlängen und Normen

- **Norm** = Fachbegriff für Massstab zur Längenmessung eines Vektors.
- **Manhattan-Norm ($L_1$-Norm):** Summe der Beträge aller Komponenten (wie ein Taxi im Strassenraster von New York).
  - Beispiel: $3\text{ km}$ Osten, $4\text{ km}$ Süden $\implies \vert{}3\vert{} + \vert{}-4\vert{} = 7$.

### Seite 13: Euklidische Norm ($L_2$) & Maximum-Norm ($L_\infty$)

- **Euklidische Norm ($L_2$-Norm):** Direkte Luftlinie (Pythagoras).
  - Beispiel für $\vec{a} = \begin{pmatrix} 3 \\ -4 \end{pmatrix}$: $\sqrt{3^2 + (-4)^2} = \sqrt{25} = 5$.
- **Maximum-Norm ($\infty$-Norm):** Nur der grösste Betrag einer einzelnen Komponente zählt ($\max(\vert{}3\vert{}, \vert{}-4\vert{}) = 4$).

| Norm                           | Misst primär       | Typische Frage                 | Motto     | Einsatz in der Informatik                  |
| :----------------------------- | :----------------- | :----------------------------- | :-------- | :----------------------------------------- |
| **2-Norm ($L_2$)**             | Geometrische Länge | "Wie weit?"                    | "Direkt"  | Standard-Abstände, Ähnlichkeiten messen    |
| **1-Norm ($L_1$)**             | Gesamtbetrag       | "Wie viel insgesamt?"          | "Sparsam" | Merkmale auswählen, Rauschen unterdrücken  |
| **$\infty$-Norm ($L_\infty$)** | Maximalwert        | "Was ist der schlimmste Fall?" | "Extrem"  | Fehlergrenzen prüfen, Worst-Case-Szenarien |

### Seite 14: Python-Übung - 1-Norm, 2-Norm und $\infty$-Norm

Berechnung aller drei Normen für $\vec{v} = \begin{pmatrix} 3 \\ -4 \\ 1 \end{pmatrix}$:

```python
import numpy as np

v = np.array([3, -4, 1])

print("Vektor:", v)
print("1-Norm:", np.linalg.norm(v, 1))      # 8.0
print("2-Norm:", np.linalg.norm(v, 2))      # 5.0990195135927845
print("∞-Norm:", np.linalg.norm(v, np.inf)) # 4.0
```

## Notizen vom 11.12.2026

[Link zum Skript](./python/trigonometrie/tag-4.py)

### Seite 15: 1.3 Vektoroperationen (Strichrechnungen)

- **Addition:** $\vec{a} + \vec{b} = \begin{pmatrix} x_1 + x_2 \\ y_1 + y_2 \\ z_1 + z_2 \end{pmatrix}$
- **Subtraktion:** $\vec{a} - \vec{b} = \begin{pmatrix} x_1 - x_2 \\ y_1 - y_2 \\ z_1 - z_2 \end{pmatrix}$
- **Beispiel:** $$\begin{pmatrix} 1 \\ 2 \\ 3 \\ 4 \\ 5 \end{pmatrix} + \begin{pmatrix} 1 \\ 1 \\ 1 \\ 1 \\ 1 \end{pmatrix} = \begin{pmatrix} 2 \\ 3 \\ 4 \\ 5 \\ 6 \end{pmatrix}$$

### Seite 16: Python-Übung & Grafische Ausführung

#### Python-Übung: Differenz zweier Vektoren

Differenz von $\vec{a} = [1, 3, -2]$ und $\vec{b} = [1, 4, -1]$:

```python
a = [1, 3, -2]
b = [1, 4, -1]

differenz = [a[0] - b[0], a[1] - b[1], a[2] - b[2]]
print("Differenz (manuell):", differenz)  # [0, -1, -1]
```

#### 1.3.2 Grafische Addition

- **Dreiecksmethode (Head-to-Tail):** Den Anfangspunkt des zweiten Vektors an die Spitze des ersten Vektors legen. Der Summenvektor zeigt vom Start des ersten zur Spitze des zweiten.
- **Parallelogramm-Methode:** Beide Vektoren am gemeinsamen Startpunkt anlegen und zum Parallelogramm ergänzen; die Diagonale ist der Summenvektor.

### Seite 17: 1.3.3 Vorgehen bei der grafischen Kräfte-Addition

1. Geeigneten Massstab wählen (z.B. $1\text{ cm} = 10\text{ N}$).
2. Kraftvektoren $\vec{F}_1, \vec{F}_2$ am gemeinsamen Anfangspunkt zeichnen.
3. Parallele zu $\vec{F}_1$ an die Spitze von $\vec{F}_2$ und Parallele zu $\vec{F}_2$ an die Spitze von $\vec{F}_1$ zeichnen.
4. Diagonale vom Startpunkt zum Schnittpunkt = resultierende Kraft $\vec{F}_R$.
5. Länge messen und mit dem Massstab zurückrechnen.

### Seite 18: Rechenbeispiele zur grafischen Addition & Subtraktion

Gegeben: $\vec{v} = \begin{pmatrix} 3 \\ 1 \end{pmatrix}$ und $\vec{u} = \begin{pmatrix} -1 \\ 2 \end{pmatrix}$

- **Beispiel 1 (Addition):** $$\vec{v} + \vec{u} = \begin{pmatrix} 3 \\ 1 \end{pmatrix} + \begin{pmatrix} -1 \\ 2 \end{pmatrix} = \begin{pmatrix} 2 \\ 3 \end{pmatrix}$$
- **Beispiel 2 (Subtraktion via Gegenvektor):** Gegenvektor $-\vec{u} = \begin{pmatrix} 1 \\ -2 \end{pmatrix}$ an die Spitze von $\vec{v}$ anhängen: $$\vec{v} - \vec{u} = \begin{pmatrix} 3 \\ 1 \end{pmatrix} - \begin{pmatrix} -1 \\ 2 \end{pmatrix} = \begin{pmatrix} 4 \\ -1 \end{pmatrix}$$

## Notizen vom 18.12.2026

[Link zum Skript](./python/trigonometrie/tag-5.py)

### Seite 19: 1.4.1 Skalarmultiplikation

Multiplikation eines Vektors mit einer reellen Zahl (Skalar $\lambda$ bzw. $k$): $$\lambda \cdot \vec{v} = \begin{pmatrix} \lambda v_x \\ \lambda v_y \end{pmatrix}$$

- $\lambda > 1$: **Streckung** (Vektor wird länger)
- $0 < \lambda < 1$: **Stauchung** (Vektor wird kürzer)
- $\lambda < 0$: **Richtungsumkehr** (Gegenvektor, ggf. gestreckt/gestaucht)

### Seite 20: Python-Übung - Skalarmultiplikation

Gegeben: $\vec{v} = \begin{pmatrix} 2 \\ 1 \end{pmatrix}$, gesucht: a) $\lambda = 3$, b) $\lambda = -2$

```python
import numpy as np
import matplotlib.pyplot as plt

v = np.array([[2], [1]])
v_pos = 3 * v
v_neg = -2 * v

print("v =\n", v)
print("3*v =\n", v_pos)
print("-2*v =\n", v_neg)

plt.figure(figsize=(6, 6))
for vec, label, color in zip([v, v_pos, v_neg], ["v", "3*v", "-2*v"], ["blue", "green", "red"]):
    plt.quiver(0, 0, vec[0, 0], vec[1, 0], angles="xy", scale_units="xy", scale=1, color=color, label=label)

plt.xlim(-6, 7)
plt.ylim(-3, 4)
plt.axhline(0, color="black", linewidth=0.5)
plt.axvline(0, color="black", linewidth=0.5)
plt.grid(True, linestyle="--", alpha=0.6)
plt.legend()
plt.title("Skalarmultiplikation: v, 3*v und -2*v")
plt.show()
```

### Seite 21: 1.5 Linearkombination - Kräfteplan & Parallelverschiebung

Eine **Linearkombination** ist eine Summe mehrerer Vektoren, wobei jeder Vektor mit einem Linearfaktor (Skalar) multipliziert sein kann.

- **Lageplan:** Nur die Richtungen (Winkel $\alpha_1$ bis $\alpha_4$) der Kräfte $\vec{F}_1 \dots \vec{F}_4$ werden am gemeinsamen Angriffspunkt eingetragen.
- **Kräfteplan:** Die Vektoren werden per **Parallelverschiebung** (Kopf-an-Schwanz) massstäblich aneinandergereiht. Die Verbindung vom Startpunkt zur letzten Spitze ergibt die **Resultierende $\vec{R}$**.
- **Übertragung:** $\vec{R}$ wird per Parallelverschiebung zurück in den Situationsplan übertragen.

```python
import numpy as np
import matplotlib.pyplot as plt

def polar_to_vec(betrag, winkel_grad):
    rad = np.radians(winkel_grad)
    return np.array([betrag * np.cos(rad), betrag * np.sin(rad)])

# Beispielwerte (optisch an die Skizze auf PDF Seite 21 angelehnt)
kraefte = [
    ("F1", polar_to_vec(6.0, 40),  "#d62728"),
    ("F2", polar_to_vec(6.5, 100), "#1f77b4"),
    ("F3", polar_to_vec(7.5, 200), "#2ca02c"),
    ("F4", polar_to_vec(4.0, 270), "#9467bd"),
]

R = sum(v for _, v, _ in kraefte)

fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(12, 6))

# Links: Lageplan
for name, v, color in kraefte:
    ax1.quiver(0, 0, v[0], v[1], angles="xy", scale_units="xy", scale=1, color=color, label=name)
ax1.annotate("", xy=(R[0], R[1]), xytext=(0, 0),
             arrowprops=dict(arrowstyle="->", color="black", linestyle="--", linewidth=1.8))
ax1.plot([], [], color="black", linestyle="--", label="R (Resultierende)")
ax1.set_xlim(-9, 8); ax1.set_ylim(-6, 8)
ax1.axhline(0, color="gray", linewidth=0.5); ax1.axvline(0, color="gray", linewidth=0.5)
ax1.grid(True, linestyle="--", alpha=0.5); ax1.set_aspect("equal")
ax1.legend(); ax1.set_title("Lageplan (gleicher Angriffspunkt)")

# Rechts: Kräfteplan (Parallelverschiebung)
start = np.array([0.0, 0.0])
for name, v, color in kraefte:
    ax2.quiver(start[0], start[1], v[0], v[1], angles="xy", scale_units="xy", scale=1, color=color, label=name)
    start = start + v
ax2.annotate("", xy=(R[0], R[1]), xytext=(0, 0),
             arrowprops=dict(arrowstyle="->", color="black", linestyle="--", linewidth=1.8))
ax2.plot([], [], color="black", linestyle="--", label=f"R (|R| ≈ {np.linalg.norm(R):.2f})")
ax2.set_xlim(-6, 9); ax2.set_ylim(-2, 12)
ax2.axhline(0, color="gray", linewidth=0.5); ax2.axvline(0, color="gray", linewidth=0.5)
ax2.grid(True, linestyle="--", alpha=0.5); ax2.set_aspect("equal")
ax2.legend(); ax2.set_title("Kräfteplan (Parallelverschiebung)")

plt.tight_layout()
plt.show()
```

### Seite 22: Rechenbeispiel - Resultierende Kraft (Tabelle)

Allgemeine Linearkombination: $\vec{u} = a \cdot \vec{v}_1 + b \cdot \vec{v}_2 + c \cdot \vec{v}_3$ (Reihenfolge der Kräfte beim Zeichnen spielt keine Rolle - **Kommutativgesetz**).

| Kraft   | Betrag $F$ (kN)         | Winkel (Grad)                       | Winkel (Bogenmass) | $F \cdot \cos(\alpha)$ | $F \cdot \sin(\alpha)$ |
| :------ | :---------------------- | :---------------------------------- | :----------------- | :--------------------- | :--------------------- |
| $F_1$   | $15$                    | $180^\circ$                         | $3{,}1416$         | $-15{,}00000$          | $0{,}00000$            |
| $F_2$   | $10$                    | $45^\circ$                          | $0{,}7854$         | $7{,}07107$            | $7{,}07107$            |
| $F_3$   | $20$                    | $15^\circ$                          | $0{,}2618$         | $19{,}31852$           | $5{,}17638$            |
| $F_4$   | $35$                    | $300^\circ$                         | $5{,}2360$         | $17{,}50000$           | $-30{,}31089$          |
| **$R$** | **$34{,}07\text{ kN}$** | **$\varphi \approx 57{,}98^\circ$** |                    | **$28{,}88958$**       | **$-18{,}06344$**      |

- **Winkelberechnung:** $$\tan(\varphi_R) = \frac{R_y}{R_x} = \frac{-18{,}06344}{28{,}88958} = -0{,}62526 \implies \alpha = -32{,}016^\circ$$ Bezogen auf die vertikale Achse (wie in der Skizze auf Seite 23): $90^\circ - 32{,}016^\circ \approx 57{,}98^\circ$.

### Seite 23: Grafische Überprüfung des Rechenbeispiels

Dasselbe Beispiel von Seite 22 wird massstäblich ($1\text{ cm} = 5\text{ kN}$) im **Lageplan** und **Kräfteplan** gezeichnet:

- **Gemessene Länge:** $R = 6{,}81\text{ cm} \implies R \approx 34{,}1\text{ kN}$
- **Gemessener Winkel:** $\varphi \approx 58^\circ$ (stimmt sehr gut mit der rechnerischen Lösung von $57{,}98^\circ$ überein).

### Seite 24 & 25: Python-Übung - Skalierte Vektoren & Linearkombination

Gegeben: $\vec{v}_1 = \begin{pmatrix} 1 \\ 2 \end{pmatrix}$ und $\vec{v}_2 = \begin{pmatrix} 3 \\ 1 \end{pmatrix}$. Gesucht: $2\vec{v}_1$, $-1\vec{v}_2$ und $2\vec{v}_1 - 1\vec{v}_2$.

```python
import numpy as np
import matplotlib.pyplot as plt

def plot_vectors(vectors, labels, title):
    plt.figure(figsize=(8, 8))
    colors = ["blue", "green", "orange", "red", "purple"]
    for i, v in enumerate(vectors):
        plt.quiver(0, 0, v[0, 0], v[1, 0], angles="xy", scale_units="xy",
                   scale=1, color=colors[i % len(colors)], label=labels[i])
    limit = np.max(np.abs(np.array([v.flatten() for v in vectors]))) + 1
    plt.xlim(-limit, limit)
    plt.ylim(-limit, limit)
    plt.axhline(0, color="black", linewidth=0.5)
    plt.axvline(0, color="black", linewidth=0.5)
    plt.grid(True, linestyle="--", alpha=0.6)
    plt.legend()
    plt.title(title)
    plt.show()

v1 = np.array([[1], [2]])
v2 = np.array([[3], [1]])
a, b = 2, -1
v_lin = a * v1 + b * v2

plot_vectors(
    vectors=[v1, v2, a*v1, b*v2, v_lin],
    labels=["v1", "v2", "a*v1", "b*v2", "a*v1 + b*v2"],
    title="Linearkombination: v1, v2, a*v1, b*v2 und Ergebnis"
)
```

### Seiten 26-29: Lernkontrolle (1. Teil)

#### A1) Punkt $P(2; 1)$ als Spaltenvektor und Dimension

```python
import numpy as np

P = np.array([[2], [1]])
print("P =", P)
print("Anzahl der Dimensionen:", P.shape[0])
```

## Notizen vom 08.01.2027

[Link zum Skript](./python/trigonometrie/tag-6.py)

### Seiten 26-29: Lernkontrolle (1. Teil)

#### A2) Vektoraddition in Python

Addition von $\vec{v}_1 = \begin{pmatrix} 2 \\ 1 \end{pmatrix}$ und $\vec{v}_2 = \begin{pmatrix} 3 \\ 4 \end{pmatrix}$:

```python
import numpy as np

v1 = np.array([[2], [1]])
v2 = np.array([[3], [4]])
v_sum = v1 + v2
print("v1 + v2 =\n", v_sum)
```

#### A3) Resultierende Kraft (zeichnerisch & rechnerische Kontrolle)

Zwei Schlepper ziehen mit $F_1 = 700\text{ kN}$ und $F_2 = 600\text{ kN}$ unter $\alpha = 50^\circ$:

- **Zeichnerisch:** Massstab $1\text{ cm} = 100\text{ kN}$ wählen, Kräfteparallelogramm / Kräfteplan zeichnen $\implies R \approx 11{,}8\text{ cm} \approx 1180\text{ kN}$.
- **Rechnerisch (Kosinussatz):** $$R = \sqrt{700^2 + 600^2 + 2 \cdot 700 \cdot 600 \cdot \cos(50^\circ)} \approx 1178{,}96\text{ kN}$$

#### A4) Addition und Subtraktion von Vektoren (Handrechnung)

$$\begin{pmatrix} 7 \\ 9 \end{pmatrix} + \begin{pmatrix} 1 \\ 4 \end{pmatrix} = \begin{pmatrix} 8 \\ 13 \end{pmatrix}, \quad \begin{pmatrix} 1 \\ 2 \\ 3 \end{pmatrix} + \begin{pmatrix} 4 \\ 5 \\ 6 \end{pmatrix} = \begin{pmatrix} 5 \\ 7 \\ 9 \end{pmatrix}, \quad \begin{pmatrix} -6 \\ 5 \\ 4 \end{pmatrix} - \begin{pmatrix} 3 \\ 2 \\ 1 \end{pmatrix} = \begin{pmatrix} -9 \\ 3 \\ 3 \end{pmatrix}$$

#### A5) Mehrere Vektoren addieren / subtrahieren

- **a)** $\begin{pmatrix} 4 \\ 8 \\ 16 \\ 32 \end{pmatrix} + \begin{pmatrix} 5 \\ 8 \\ -10 \\ 7 \end{pmatrix} + \begin{pmatrix} -5 \\ -8 \\ 10 \\ -7 \end{pmatrix} + \begin{pmatrix} 6 \\ 111 \\ 90 \\ -45 \end{pmatrix} = \begin{pmatrix} 10 \\ 119 \\ 106 \\ -13 \end{pmatrix}$
- **b)** $\begin{pmatrix} 5 \\ 7 \end{pmatrix} - \begin{pmatrix} 4 \\ 3 \end{pmatrix} - \begin{pmatrix} -1 \\ 2 \end{pmatrix} = \begin{pmatrix} 2 \\ 2 \end{pmatrix}$

#### A6) Linearkombination und Norm

Gegeben: $\vec{v}_1 = \begin{pmatrix} 2 \\ 1 \end{pmatrix}$, $\vec{v}_2 = \begin{pmatrix} -1 \\ 3 \end{pmatrix}$

- **Rechnerisch:** $\vec{w} = 3\vec{v}_1 - 2\vec{v}_2 = \begin{pmatrix} 8 \\ -3 \end{pmatrix}$, $\vert{}\vec{w}\vert{} = \sqrt{8^2 + (-3)^2} = \sqrt{73} \approx 8{,}54$

```python
import numpy as np

v1 = np.array([[2], [1]])
v2 = np.array([[-1], [3]])
w = 3 * v1 - 2 * v2
print("Ergebnis w =\n", w)
print(f"Länge (Norm): {np.linalg.norm(w):.2f}")
```

#### A7) Visualisierung <<Head-to-tail>>

```python
import numpy as np
import matplotlib.pyplot as plt

a = np.array([[1], [2]])
b = np.array([[3], [1]])
s = a + b

plt.figure(figsize=(6, 6))
plt.arrow(0, 0, a[0, 0], a[1, 0], head_width=0.2, color="blue", length_includes_head=True, label="a")
plt.arrow(a[0, 0], a[1, 0], b[0, 0], b[1, 0], head_width=0.2, color="green", length_includes_head=True, label="b (an a)")
plt.arrow(0, 0, s[0, 0], s[1, 0], head_width=0.2, color="red", alpha=0.6, width=0.04, length_includes_head=True, label="Summe s")
plt.xlim(0, 5); plt.ylim(0, 5)
plt.grid(True, linestyle="--", alpha=0.6); plt.legend()
plt.title("Vektoraddition Head-to-tail")
plt.show()
```

#### A8) Verbindungsvektor berechnen

Punkte $A(1; 1)$ und $B(-1; -1)$: $$\vec{AB} = \vec{b} - \vec{a} = \begin{pmatrix} -1 \\ -1 \end{pmatrix} - \begin{pmatrix} 1 \\ 1 \end{pmatrix} = \begin{pmatrix} -2 \\ -2 \end{pmatrix}$$

#### A9) Vektoraddition mit grafischer Darstellung

Gegeben: $\vec{a} = \begin{pmatrix} 3 \\ 4 \end{pmatrix}$, $\vec{b} = \begin{pmatrix} 1 \\ 2 \end{pmatrix} \implies \vec{c} = \begin{pmatrix} 4 \\ 6 \end{pmatrix}$

```python
import numpy as np
import matplotlib.pyplot as plt

a = np.array([3, 4])
b = np.array([1, 2])
c = a + b
print("Ergebnis c =", c)

plt.figure(figsize=(6, 6))
plt.quiver(0, 0, a[0], a[1], color="blue", angles="xy", scale_units="xy", scale=1, label="a")
plt.quiver(a[0], a[1], b[0], b[1], color="green", angles="xy", scale_units="xy", scale=1, label="b")
plt.quiver(0, 0, c[0], c[1], color="red", angles="xy", scale_units="xy", scale=1, label="c = a + b")
plt.xlim(-1, 6); plt.ylim(-1, 8)
plt.grid(True); plt.legend()
plt.title("Vektoraddition c = a + b")
plt.show()
```

#### A10) Schiffsweg als Vektor darstellen

```python
import matplotlib.pyplot as plt

ost, nord = 4, 3
plt.figure(figsize=(5, 5))
plt.quiver(0, 0, ost, nord, angles="xy", scale_units="xy", scale=1, color="orange", label="Schiffsweg v")
plt.xlim(-1, 5); plt.ylim(-1, 5)
plt.grid(True)
plt.axhline(0, color="black", linewidth=1); plt.axvline(0, color="black", linewidth=1)
plt.title("Schiffsweg: 4 km Osten, 3 km Norden")
plt.xlabel("Osten (x)"); plt.ylabel("Norden (y)")
plt.legend(); plt.show()
```

#### A11) Das Ziel erreichen (Inverses Problem)

Gesucht: $x_1 \begin{pmatrix} 4 \\ 1 \end{pmatrix} + x_2 \begin{pmatrix} 2 \\ 3 \end{pmatrix} = \begin{pmatrix} 10 \\ 10 \end{pmatrix}$ mit $x_1, x_2 \in \{0, \dots, 5\}$.

- **Lösung:** $x_1 = 1$, $x_2 = 3$.

```python
import numpy as np

v1 = np.array([[4], [1]])
v2 = np.array([[2], [3]])
target = np.array([[10], [10]])

for x1 in range(6):
    for x2 in range(6):
        if np.array_equal(x1 * v1 + x2 * v2, target):
            print(f"Lösung gefunden: x1 = {x1}, x2 = {x2}")
            A = np.column_stack((v1, v2))
            print("Kontrolle A @ x =\n", A @ np.array([[x1], [x2]]))
```

#### A12) Den Raum aufspannen (The Grid)

- **Antwort zur Zusatzfrage:** Bei linear abhängigen Vektoren wie $\vec{v}_1 = \begin{pmatrix} 1 \\ 2 \end{pmatrix}$ und $\vec{v}_2 = \begin{pmatrix} 2 \\ 4 \end{pmatrix}$ ($\vec{v}_2 = 2\vec{v}_1$) kollabiert das 2D-Gitter zu einer einzigen **Geraden** durch den Ursprung.

```python
import numpy as np
import matplotlib.pyplot as plt

def plot_span(v1, v2, title):
    points_x, points_y = [], []
    for c in range(-4, 5):
        for d in range(-4, 5):
            p = c * v1 + d * v2
            points_x.append(p[0, 0])
            points_y.append(p[1, 0])
    plt.figure(figsize=(6, 6))
    plt.scatter(points_x, points_y, s=15, color="blue", label="Linearkombinationen")
    plt.scatter(0, 0, s=60, color="red", label="Ursprung")
    plt.axhline(0, color="black", linewidth=0.5); plt.axvline(0, color="black", linewidth=0.5)
    plt.grid(True, linestyle="--", alpha=0.6); plt.legend()
    plt.title(title); plt.show()

plot_span(np.array([[2], [1]]), np.array([[1], [-1]]), "Unabhängige Vektoren (2D-Gitter)")
plot_span(np.array([[1], [2]]), np.array([[2], [4]]), "Abhängige Vektoren (1D-Gerade)")
```
