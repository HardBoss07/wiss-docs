# Modul 323 - Funktional programmieren

## 323-01A SideQuest: Einführung in Listen, Schleifen & Unit-Testing

### 1. Grundlagen: Imperatives Filtern von Objektlisten

Beim klassischen (imperativen) Ansatz werden Collections über explizite Kontrollstrukturen (`for`- oder `for-each`-Schleifen) durchlaufen, um Elemente anhand bestimmter Bedingungen in eine neue Ergebnisliste zu übertragen.

| Konzept / Methode                    | Beschreibung                                                                                                    | Praxisbezug (`StudentFilter`)                                                                                                |
| :----------------------------------- | :-------------------------------------------------------------------------------------------------------------- | :--------------------------------------------------------------------------------------------------------------------------- |
| **`ArrayList<T>`**                   | Dynamische Liste zur Speicherung von Objekten eines definierten Typs.                                           | Verwaltung einer Liste von `Student`-Objekten mit Attributen (`id`, `age`, `className`, `firstName`).                        |
| **`for-each`-Schleife**              | Iteriert sequenziell über alle Elemente einer Collection, ohne einen manuellen Index zu führen.                 | Prüft pro `Student` die Bedingung (`getAge() == age` bzw. `className.equals(...)`) und fügt Treffer einer neuen Liste hinzu. |
| **Kapselung & Getter**               | Zugriff auf private Objektattribute über definierte Getter-Methoden statt direkter Feldmanipulation.            | Auslesen von `student.getAge()` und `student.getClassName()` zur Auswertung und Konsolenausgabe.                             |
| **JUnit 5 (`@BeforeEach`, `@Test`)** | Automatisiertes Testen einzelner Methoden auf erwartete Rückgabewerte und Randfälle (z.B. leere Trefferlisten). | Verifikation von `filterByAge` und `filterByClassName` mittels `assertEquals` und `assertTrue(result.isEmpty())`.            |

### 2. Zusammenfassung & Einordnung

Der imperative Ansatz beschreibt schrittweise das **Wie** der Verarbeitung (neue Liste instanziieren, Elemente iterieren, Bedingung prüfen, Element hinzufügen). Er bildet die Basis für das Verständnis von Collection-Verarbeitung und dient als direkter Vergleichswert zum späteren deklarativen Stream-Ansatz.

## 323-01B SideQuest: Einführung in die Java Streaming API

### 1. Kernkonzepte der Streaming API

Die Java Streaming API verarbeitet Collections deklarativ, ohne die ursprüngliche Datenquelle zu verändern (Immutability-Prinzip). Operationen in einer Stream-Pipeline sind **Lazy** (verzögert) und werden erst durch eine abschliessende **Terminal Operation** ausgewertet.

```text
  +--------------------+      +-----------------------+      +-----------------------+
  |   Datenquelle      | ---> | Intermediate Ops      | ---> | Terminal Operation    |
  | (List / IntStream) |      | (filter, map, boxed)  |      | (collect, forEach)    |
  +--------------------+      +-----------------------+      +-----------------------+
                                  (Lazy Evaluation)             (Löst Verarbeitung aus)
```

### 2. Zentrale Operationen im Überblick

| Kategorie            | Operation                       | Funktion & Einsatz                                                                        | Beispiel aus SQ01B                                        |
| -------------------- | ------------------------------- | ----------------------------------------------------------------------------------------- | --------------------------------------------------------- |
| **Stream-Erzeugung** | `IntStream.range(start, end)`   | Erzeugt einen primitiven `IntStream` von `start` (inklusive) bis `end` (exklusive).       | `IntStream.range(0, 101)` für Zahlen von 0 bis 100.       |
| **Intermediate**     | `.boxed()`                      | Wandelt primitive `int`-Werte eines `IntStream` in `Integer`-Wrapper-Objekte um (Boxing). | Notwendig, um Zahlen in eine `List<Integer>` zu sammeln.  |
| **Intermediate**     | `.filter(Predicate)`            | Behält nur Elemente im Stream, auf die die übergebene Bedingung zutrifft.                 | `.filter(value -> value % divisor == 0)` für Teilbarkeit. |
| **Terminal**         | `.collect(Collectors.toList())` | Sammelt die verarbeiteten Stream-Elemente in einer neuen `List`.                          | Rückgabe der gefilterten Zahlenliste in `filterNumbers`.  |
| **Terminal**         | `.forEach(Consumer)`            | Führt für jedes verbleibende Element eine Aktion ohne Rückgabewert aus.                   | Ausgabe der gefilterten Listen auf der Konsole.           |

### 3. Zusammenfassung & Einordnung

Statt Schleifen und temporäre Ergebnislisten manuell zu verwalten, formuliert die Streaming API das **Was** (gewünschte Transformation und Filterkriterien). Dadurch wird Code kompakter, besser lesbar und vermeidet Seiteneffekte auf der Ausgangsliste.

## 323-01C SideQuest: Funktionale Interfaces (`Consumer`) und Lambda-Ausdrücke

### 1. Das `Consumer<T>`-Interface und seine Einsatzformen

Ein **Funktionales Interface** besitzt genau eine abstrakte Methode und bildet in Java die Grundlage für Lambda-Ausdrücke. Das Interface `java.util.function.Consumer<T>` nimmt ein Argument vom Typ `T` entgegen und verarbeitet es über die Methode `void accept(T t)` ohne Rückgabewert.

| Variante                        | Syntax-Aufbau                                                                               | Eigenschaften & Einsatzgebiet                                                                                             |
| ------------------------------- | ------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------- |
| **1. Anonyme innere Klasse**    | `Consumer<Buch> c = new Consumer<Buch>() { @Override public void accept(Buch b) { ... } };` | Explizite, klassische Java-Syntax; macht die Implementierung von `accept()` sichtbar, erzeugt aber viel Boilerplate-Code. |
| **2. Consumer-Lambda-Objekt**   | `Consumer<Buch> c = (b) -> System.out.println(...);`                                        | Kompakte Schreibweise als wiederverwendbare Variable; bei mehreren Anweisungen wird ein `{ ... }`-Block verwendet.        |
| **3. Direkter Lambda-Ausdruck** | `buecher.forEach((b) -> System.out.println(...));`                                          | Inline-Übergabe direkt an Methoden wie `list.forEach(...)`; vermeidet unnötige Hilfsvariablen und hält den Code schlank.  |

### 2. Kernerkenntnis

Lambda-Ausdrücke sind keine eigenständigen Konstrukte losgelöst vom Typsystem, sondern eine verkürzte Schreibweise zur Instanziierung funktionaler Interfaces wie `Consumer<T>`. Die Methode `forEach()` einer Liste erwartet genau einen solchen `Consumer` und wendet ihn auf jedes Element an.

## 323-02A SideQuest: Funktionale Auswertungen auf komplexen Objekten

### 1. Stream-Pipelines mit komplexen Objekten (`Book`)

Bei komplexen Datenmodellen (wie `Book` mit `title`, `author`, `releaseYear` und `soldCopies`) werden Objekte zunächst gefiltert, bei Bedarf auf primitive Zahlentypen projiziert und anschliessend über elementare Terminal-Operationen ausgewertet.

| Operation / Methode            | Rückgabetyp                   | Beschreibung & Anwendung auf `List<Book>`                                                                                                                                                                           |
| ------------------------------ | ----------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **`.count()`**                 | `long`                        | Zählt alle Elemente im Stream (z.B. Gesamtanzahl Bücher oder Bücher nach dem Jahr 2000 nach `.filter(...)`).                                                                                                        |
| **`.mapToInt(ToIntFunction)`** | `IntStream`                   | Extrahiert ein ganzzahliges Attribut (z.B. `Book::getSoldCopies` oder `Book::getReleaseYear`) in einen primitiven `IntStream`.                                                                                      |
| **`.sum()`**                   | `int`                         | Summiert alle Werte eines `IntStream` (z.B. Gesamtauflage aller Bücher oder verkaufte Kopien von _J. K. Rowling_).                                                                                                  |
| **`.average()`**               | `OptionalDouble`              | Berechnet den arithmetischen Mittelwert eines `IntStream` (liefert ein `OptionalDouble` für den Fall leerer Streams).                                                                                               |
| **`.min(...)` / `.max(...)**`  | `Optional<T>` / `OptionalInt` | Ermittelt Minimum oder Maximum - entweder direkt auf dem `IntStream` (z.B. spätestes Erscheinungsjahr) oder mittels `Comparator.comparingInt(...)` auf dem gesamten `Book`-Objekt (z.B. ältestes Buch inkl. Titel). |
