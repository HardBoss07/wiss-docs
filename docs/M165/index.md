# Modul 165 - NoSQL-Datenbanken einsetzen

## 165-1A SideQuest: Einführung & NoSQL-Paradigmen

### 01 Einführung & Grundlagen

**NoSQL (Not Only SQL)** bezeichnet nicht-relationale, verteilte Datenbankmanagementsysteme, die für grosse Datenmengen, hohe Skalierbarkeit und flexible Datenstrukturen entwickelt wurden. Im Gegensatz zu klassischen RDBMS (Relational Database Management Systems) verzichten NoSQL-Datenbanken auf starre Tabellenschemata, komplexe Joins und Fremdschlüssel-Beziehungen, sondern verwalten Entitäten primär über eindeutige IDs (Primary Keys / Partition Keys).

#### Einsatzzwecke von NoSQL-Datenbanken

- **Caching & Session-Management:** Extrem schnelle Lese-/Schreibzugriffe im Arbeitsspeicher (z.B. Warenkörbe, User-Sessions).
- **Datenanalyse & Big Data:** Verarbeitung riesiger unstrukturierter oder semi-strukturierter Datenströme (z.B. IoT-Sensordaten, Logfiles).
- **Data Warehouse & Data Lakes:** Speicherung und Auswertung massiver Datenmengen ohne vorab definiertes starres Schema (_Schema-on-Read_).
- **Full-Text Search:** Indizierung und rasche Durchsuchung grosser Textmengen (z.B. Produktsuche in Webshops).
- **Netzwerke & Graphen:** Abbildung komplexer Beziehungen (z.B. soziale Netzwerke, Empfehlungssysteme, Betrugserkennung).
- **Testing & Prototyping:** Schnelle Anpassung des Datenmodells während der Entwicklung ohne aufwendige Datenbank-Migrationen.

#### Skalierung: Vertikal vs. Horizontal

| Merkmal         | Vertikale Skalierung (Scale-Up)                                         | Horizontale Skalierung (Scale-Out)                                     |
| --------------- | ----------------------------------------------------------------------- | ---------------------------------------------------------------------- |
| **Prinzip**     | Aufrüsten eines einzelnen Servers (mehr CPU, RAM, schnellerer Storage). | Hinzufügen weiterer Server-Knoten (Nodes) zu einem verteilten Cluster. |
| **Analogie**    | Einem bestehenden Gebäude weitere Stockwerke aufsetzen.                 | Weitere eigenständige Gebäude nebenan errichten.                       |
| **Typisch für** | Relationale Datenbanken (SQL / RDBMS).                                  | NoSQL-Datenbanken.                                                     |
| **Grenzen**     | Physische Hardware-Limits und exponentiell steigende Kosten.            | Nahezu unbegrenzt erweiterbar auf günstiger Standard-Hardware.         |

_Funktionsweise der Verteilung (Partitionierung):_ NoSQL-Datenbanken berechnen mittels einer **Hash-Funktion** aus dem _Primary Key_ einen Wert innerhalb eines definierten _Key Spaces_. Dieser Hash bestimmt exakt, auf welchem Server (Partition/Shard) der Datensatz gespeichert und wiedergefunden wird.

### 02 Videonotizen & Kernkonzepte

#### 1. Gegenüberstellung: SQL (Relational) vs. NoSQL (Non-Relational)

| Kriterium            | SQL / Relationale Datenbanken                                   | NoSQL / Nicht-relationale Datenbanken                                           |
| -------------------- | --------------------------------------------------------------- | ------------------------------------------------------------------------------- |
| **Datenmodell**      | Tabellen mit festen Zeilen und Spalten.                         | Flexibel: Dokumente, Key-Value, Wide-Column, Graphen.                           |
| **Schema**           | Fix (_Schema-on-Write_), strikte Datentypen.                    | Dynamisch / schemalos (_Schema-on-Read_), einfache Evolution.                   |
| **Beziehungen**      | Normalisierung (1NF-3NF), Fremdschlüssel (Foreign Keys), Joins. | Denormalisierung, eingebettete Objekte oder Referenzierung über eindeutige IDs. |
| **Konsistenzmodell** | **ACID** (Atomicity, Consistency, Isolation, Durability).       | **BASE** (Basically Available, Soft state, Eventual consistency).               |
| **Skalierung**       | Primär vertikal (Scale-Up).                                     | Primär horizontal (Scale-Out über Cluster).                                     |

#### 2. Das CAP-Theorem

Das CAP-Theorem besagt, dass ein verteiltes Datenbanksystem im Falle einer Netzwerkpartitionierung (Ausfall der Kommunikation zwischen Knoten) niemals alle drei Garantien gleichzeitig erfüllen kann:

- **C - Consistency (Konsistenz):** Jeder Lesezugriff liefert immer den aktuellsten Schreibstand zurück.
- **A - Availability (Verfügbarkeit):** Jede Anfrage erhält eine nicht-fehlerhafte Antwort (auch wenn Daten eventuell nicht auf dem allerneuesten Stand sind).
- **P - Partition Tolerance (Partitionstoleranz):** Das System arbeitet weiter, selbst wenn Nachrichten zwischen Server-Knoten verloren gehen oder verzögert werden.

**Einordnung der Datenbanksysteme:**

- **CA (Consistency & Availability):** Klassische relationale Datenbanken (z.B. PostgreSQL, MySQL auf Einzelservern) - geben bei Netzwerkpartitionierung die Verfügbarkeit auf, um Konsistenz zu wahren.
- **CP (Consistency & Partition Tolerance):** **MongoDB**, **Apache Kafka** - priorisieren Datenkonsistenz; bei einer Netzwerkstörung werden betroffene Knoten vorübergehend gesperrt, bis die Konsistenz wiederhergestellt ist.
- **AP (Availability & Partition Tolerance):** **Apache Cassandra** - priorisiert maximale Verfügbarkeit; Knoten nehmen weiterhin Schreib- und Lesezugriffe an, Daten gleichen sich im Hintergrund an (_Eventual Consistency_).

#### 3. Demo-Zusammenfassung: Tabular / Wide-Column Model

In der praktischen Demo (DataStax Astra DB / Apache Cassandra) wird mit der **Cassandra Query Language (CQL)** gearbeitet, deren Syntax stark an SQL angelehnt ist:

- **Keyspace:** Logische Gruppierung von Tabellen (vergleichbar mit einem Datenbank-Schema in SQL, z.B. `USE tabular;`).
- **Partition Key:** Der erste Teil des `PRIMARY KEY` (z.B. `book_id` oder `country`). Er bestimmt physisch, auf welchem Cluster-Knoten die Daten gespeichert werden. Abfragen über `WHERE` sind effizient nur über diesen Partition Key möglich.
- **Clustering Keys:** Weitere Spalten im `PRIMARY KEY` (z.B. `name`, `url`), welche die Sortierreihenfolge der Daten innerhalb einer Partition festlegen.
- **Komplexe Datentypen:** CQL unterstützt direkt Sammlungen wie `set<text>` (z.B. für mehrere Buch-Kategorien in einer einzigen Zelle ohne Zwischentabelle) sowie `uuid` und `timestamp`.

### 03 NoSQL-Paradigmen im Detail

#### 1. Key-Value-Store

- **Grundprinzip:** Das einfachste NoSQL-Modell. Daten werden als assoziatives Array (Dictionary/Hash-Map) gespeichert. Jeder Eintrag besteht aus einem eindeutigen Schlüssel (_Key_) und einem beliebigen Wert (_Value_ - Text, JSON, Binärdaten). Die Datenbank behandelt den Value als undurchsichtigen Datenblock (BLOB).
- **Abfrage:** Ausschliesslich über den eindeutigen Key (`GET`, `SET`, `DELETE`). Keine Abfragen nach Inhalten des Values möglich.
- **Vorteile:** Extrem hohe Performance ($O(1)$-Zugriff), simpelste horizontale Skalierbarkeit.
- **Nachteile:** Keine komplexen Suchabfragen, keine Beziehungen oder Aggregationen.
- **Bekannte Produkte:** Redis, Amazon DynamoDB, Riak, Memcached.
- **Einsatzgebiete:** Session-Speicherung, Warenkörbe, User-Präferenzen, Caching-Layer.

#### 2. Document-Store

- **Grundprinzip:** Weiterentwicklung des Key-Value-Stores. Daten werden als selbstbeschreibende Dokumente (meist **JSON**, BSON oder XML) in sogenannten **Collections** (statt Tabellen) abgelegt. Dokumente innerhalb derselben Collection können völlig unterschiedliche Felder und verschachtelte Strukturen (Arrays, Sub-Dokumente) besitzen.
- **Abfrage:** Abfragen sind nicht nur über die Dokument-ID, sondern über jedes beliebige Feld innerhalb der JSON-Struktur sowie über sekundäre Indizes möglich.
- **Vorteile:** Sehr hohe Flexibilität für Entwickler (entspricht direkt den Objekten im Programmcode), kein starrer Schema-Zwang.
- **Nachteile:** Redundante Datenhaltung (Denormalisierung), komplexe dokumentübergreifende Transaktionen sind langsamer als in SQL.
- **Bekannte Produkte:** MongoDB, CouchDB, Firebase Firestore, DataStax Astra (Document API).
- **Einsatzgebiete:** Content-Management-Systeme (CMS), Produktkataloge im E-Commerce, Benutzerprofile, Mobile-App-Backends.

#### 3. Wide-Column-Store

- **Grundprinzip:** Daten werden in Tabellen mit Zeilen und Spalten organisiert, jedoch **spaltenorientiert** gespeichert. Im Gegensatz zu SQL-Tabellen müssen nicht alle Zeilen dieselben Spalten besitzen; Spalten können dynamisch pro Zeile hinzugefügt werden und werden in _Column Families_ gruppiert.
- **Abfrage:** Optimiert auf extrem schnelles Lesen und Schreiben über den _Partition Key_ und _Clustering Keys_ (z.B. via CQL).
- **Vorteile:** Enorme Schreibgeschwindigkeit, hervorragende Datenkompression, mühelose Skalierung über Hunderte von Servern.
- **Nachteile:** Das Datenmodell muss strikt nach den späteren Abfragen (_Query-first Design_) entworfen werden; nachträgliche Ad-hoc-Abfragen sind teuer.
- **Bekannte Produkte:** Apache Cassandra, Google Cloud Bigtable, HBase, ScyllaDB.
- **Einsatzgebiete:** IoT-Sensordaten, Zeitreihendaten (Time-Series), Telemetrie, Log-Analysen, Messaging-Verläufe.

#### 4. Graphen-basierte Datenbank

- **Grundprinzip:** Fokus liegt nicht primär auf den einzelnen Datensätzen, sondern auf den **Beziehungen** zwischen ihnen. Die Struktur besteht aus **Knoten (Nodes)** (Entitäten wie Personen oder Orte), **Kanten (Edges)** (gerichtete Beziehungen wie _"ist befreundet mit"_ oder _"arbeitet bei"_) und **Eigenschaften (Properties)** (Key-Value-Paare an Knoten und Kanten).
- **Abfrage:** Spezielle Graph-Traversal-Sprachen wie **Cypher** (Neo4j) oder **Gremlin** (Apache TinkerPop).
- **Vorteile:** Durchsuchen tiefer Beziehungsnetzwerke (über viele Ebenen hinweg) in konstanter Zeit ohne teure SQL-`JOIN`-Operationen.
- **Nachteile:** Schwieriger horizontal über mehrere Server zu partitionieren (Sharding von Graphen ist komplex).
- **Bekannte Produkte:** Neo4j, Amazon Neptune, ArangoDB, DataStax Enterprise Graph.
- **Einsatzgebiete:** Soziale Netzwerke, Empfehlungsmaschinen (_"Kunden kauften auch..."_), Betrugserkennung (Fraud Detection), Routenplanung.

#### 5. Objektorientierte Datenbank

- **Grundprinzip:** Speichert Daten direkt in Form von **Objekten**, wie sie in objektorientierten Programmiersprachen (Java, C#, Python) existieren - inklusive ihrer Attribute, Methoden, Vererbungshierarchien und Objekt-Referenzen.
- **Abfrage:** Direkte Navigation über Objektreferenzen im Code oder objektbezogene Abfragesprachen (OQL).
- **Vorteile:** Vermeidet den sogenannten _Object-Relational Impedance Mismatch_ (kein aufwendiges ORM wie Hibernate nötig, da keine Umwandlung zwischen Objekten und Tabellen stattfindet).
- **Nachteile:** Starke Kopplung an eine spezifische Programmiersprache; im Vergleich zu Document-Stores heute seltener im breiten Web-Einsatz.
- **Bekannte Produkte:** db4o, ObjectDB, Versant, GemStone/S.
- **Einsatzgebiete:** CAD/CAM-Systeme, komplexe wissenschaftliche Simulationen, Echtzeit-Steuerungssysteme.

#### 6. In-Memory-Datenbank

- **Grundprinzip:** Hält den gesamten Datenbestand primär im **Arbeitsspeicher (RAM)** statt auf langsameren Festplatten oder SSDs. Um Datenverlust bei einem Stromausfall zu verhindern, werden meist asynchrone Snapshots oder Append-Only-Logs (AOF) auf Disk geschrieben.
- **Abfrage:** Je nach Implementierung als Key-Value-Zugriff oder über SQL-Schnittstellen.
- **Vorteile:** Mikrosekunden-Latenz (bis zu 100-mal schneller als festplattenbasierte Datenbanken), extrem hoher Durchsatz.
- **Nachteile:** Hohe Hardwarekosten pro Gigabyte (RAM ist teurer als SSD), begrenzte Speicherkapazität pro Knoten.
- **Bekannte Produkte:** Redis, Memcached, SAP HANA, Apache Ignite.
- **Einsatzgebiete:** Echtzeit-Caching, Leaderboards in Games, High-Frequency-Trading, Rate-Limiting bei APIs.

### 04 Entscheidungshilfe für Problemstellungen (Lernergebnis 3)

| Anwendungsfall / Problemstellung                                                                         | Empfohlenes Paradigma                    | Begründung                                                                                         |
| -------------------------------------------------------------------------------------------------------- | ---------------------------------------- | -------------------------------------------------------------------------------------------------- |
| **E-Commerce Produktkatalog** (unterschiedliche Attribute je Kategorie: TV hat Zoll, T-Shirt hat Grösse) | **Document-Store** (z.B. MongoDB)        | Flexibles JSON-Schema erlaubt unterschiedliche Produktattribute ohne leere `NULL`-Spalten.         |
| **Warenkorb & Login-Sessions** in einem hochfrequentierten Onlineshop                                    | **In-Memory / Key-Value** (z.B. Redis)   | Extrem schnelle Zugriffe über die Session-ID (Key) und automatisches Ablaufen (TTL).               |
| **Smart-Home / IoT-Plattform** mit Millionen Sensordaten pro Minute                                      | **Wide-Column-Store** (z.B. Cassandra)   | Optimiert für massiven parallelen Schreibdurchsatz und Partitionierung nach Sensor-ID/Zeitstempel. |
| **Karriere-Netzwerk** (LinkedIn-Klon: _"Wer kennt wen über 3 Ecken?"_)                                   | **Graph-Datenbank** (z.B. Neo4j)         | Traversierung von Beziehungsnetzen erfolgt ohne exponentiell teure `JOIN`-Tabellen.                |
| **Banküberweisungen & Buchhaltung** (strikte Transaktionssicherheit)                                     | **Relationales RDBMS** (z.B. PostgreSQL) | Zwingende Notwendigkeit von ACID-Garantien, Fremdschlüsseln und strikter Konsistenz.               |

### 05 Kontrollfragen & Prüfungsvorbereitung (ZP)

1. **Warum verzichten NoSQL-Datenbanken auf Fremdschlüssel und Normalisierung?** Weil Daten horizontal auf viele Server (Shards/Partitionen) verteilt werden. Ein `JOIN` über mehrere physische Server hinweg würde enorme Netzwerklatenzen verursachen und die Skalierbarkeit zerstören. Stattdessen werden Daten denormalisiert oder über eindeutige IDs (UUIDs) im Anwendungscode verknüpft.
2. **Was bedeutet _Eventual Consistency_?** Bei verteilten Datenbanken wird ein neuer Schreibvorgang zunächst auf einem Knoten gespeichert und anschliessend im Hintergrund auf Replikate (Spiegelserver) kopiert. Kurzzeitig können Lesezugriffe auf anderen Knoten noch alte Daten liefern, bis alle Kopien synchronisiert sind (meist innerhalb von Millisekunden).
3. **Warum heisst es heute "Not Only SQL" statt "No SQL"?** Weil viele moderne NoSQL-Systeme inzwischen eigene SQL-ähnliche Abfragesprachen (wie CQL bei Cassandra) oder SQL-Schnittstellen unterstützen, um Entwicklern den Einstieg zu erleichtern.

### 06 Erwartete Lernergebnisse (165-1A)

- **Einsatzzwecke von NoSQL-Datenbanken kennen (HANOK 1.1):** Typische Anwendungsfälle wie Caching, Session-Management, Big-Data-/Echtzeit-Analysen, Data Lakes, Full-Text Search, Graph-Beziehungen und agiles Prototyping benennen und von klassischen RDBMS abgrenzen können.
- **NoSQL-Paradigmen unterscheiden und für Problemstellungen auswählen:** Die 6 Hauptparadigmen (Key-Value, Document, Wide-Column, Graph, Objektorientiert, In-Memory) sowie CAP-Einordnung und Skalierungsmodelle kennen und für konkrete Praxisszenarien begründet das passende System auswählen.

## 165-1B SideQuest: In-Memory & Key-Value (Redis)

### 01 Einführung & Grundlagen

**Redis (Remote Dictionary Server)** ist eine Open-Source-**In-Memory-Datenbank** mit einer Schlüssel-Werte-Datenstruktur (_Key-Value-Store_), die zur Familie der nicht-relationalen NoSQL-Datenbanken gehört. Da Redis Daten primär im Arbeitsspeicher (RAM) hält und verarbeitet, erreicht es Latenzen im Sub-Millisekunden-Bereich und eignet sich sowohl als ultraschneller Cache als auch als eigenständige Multi-Model-Primärdatenbank.

#### Kernkonzepte & Architektur von Redis

- **Multi-Model-Fähigkeit:** Neben klassischen Strings unterstützt der Redis-Core nativ komplexe Datenstrukturen (Listen, Sets, Hashes, Streams) und lässt sich über Module (z.B. _RedisJSON_, _RediSearch_, _RedisGraph_) um Dokumenten-, Volltext- und Graphen-Funktionalitäten erweitern.
- **Persistenz trotz In-Memory (Durability):** Um Datenverlust bei einem Neustart oder Stromausfall zu verhindern, kombiniert Redis zwei Speichermechanismen auf Disk (idealerweise getrennt auf externem Storage wie EBS):
  - **RDB (Snapshots):** Erstellt in definierten Intervallen (z.B. alle 5 Minuten) ein vollständiges Abbild des Speichers. Sehr schnell beim Wiederherstellen, jedoch gehen Änderungen seit dem letzten Snapshot verloren.
  - **AOF (Append-Only File):** Protokolliert jeden einzelnen Schreibbefehl kontinuierlich in einer Log-Datei. Maximale Datensicherheit (_Durability_), beim Neustart werden alle Befehle erneut abgespielt.
- **Skalierung & Hochverfügbarkeit:**
  - **Replikation (Primary-Replica):** Ein Primary-Knoten verarbeitet Schreibzugriffe und repliziert diese asynchron auf mehrere Read-Replicas.
  - **Sharding:** Aufteilung des Gesamtdatenbestands über mehrere Knoten anhand von Hash-Slots, um den Arbeitsspeicher horizontal zu erweitern.
  - **Active-Active Geo-Distribution:** Synchronisation von Clustern über mehrere Rechenzentren hinweg mithilfe von **CRDTs** (_Conflict-Free Replicated Data Types_), die gleichzeitige Schreibkonflikte automatisch und verlustfrei auflösen.

#### Indexing-Strukturen in NoSQL-Datenbanken

Während relationale Datenbanken primär auf **B-Trees** setzen, nutzen NoSQL-Systeme je nach Paradigma spezialisierte Index-Strukturen:

| Index-Struktur                             | Funktionsweise                                                                                                                               | Typischer Einsatz                                                                 |
| ------------------------------------------ | -------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------- |
| **Hash-Index**                             | Berechnet über eine Hash-Funktion aus dem Key direkt die Speicheradresse im RAM ($O(1)$-Zugriff). Keine Bereichsabfragen (`<`, `>`) möglich. | Key-Value-Stores (Redis), Partition-Routing (Cassandra).                          |
| **B-Tree / B+Tree**                        | Balancierte Baumstruktur für sortierte Schlüssel; ermöglicht schnelle Punkt- und Bereichsabfragen (`$lt`, `$gt`).                            | Document-Stores (MongoDB Standard-Index für `_id` und Felder).                    |
| **LSM-Tree** (_Log-Structured Merge-Tree_) | Schreibvorgänge landen zuerst sequenziell im RAM (_MemTable_) und werden später sortiert auf Disk zusammengeführt (_SSTables_).              | Wide-Column-Stores (Apache Cassandra, RocksDB) für extrem hohen Schreibdurchsatz. |
| **Inverted Index** (_Invertierter Index_)  | Ordnet einzelnen Wörtern/Tokens die Liste der Dokumente zu, in denen sie vorkommen.                                                          | Full-Text Search (Elasticsearch, RediSearch, MongoDB Text-Index).                 |

### 02 Setup & Inbetriebnahme (Docker Compose für WSL2 / Linux)

Für die praktische Übung (Redis + MongoDB Shell zum Testen der DML-Befehle) kann folgende `docker-compose.yml` direkt in WSL2 / Ubuntu gestartet werden:

```yaml
services:
  redis:
    image: redis:7-alpine
    container_name: m165_redis
    ports:
      - '6379:6379'
    command: redis-server --appendonly yes
    volumes:
      - redis_data:/data

  mongodb:
    image: mongo:7
    container_name: m165_mongo
    ports:
      - '27017:27017'
    volumes:
      - mongo_data:/data/db

volumes:
  redis_data:
  mongo_data:
```

**Starten und Verbinden (Terminal):**

```bash
# Container starten
docker compose up -d

# In die Redis-CLI wechseln
docker exec -it m165_redis redis-cli

# Optional: In die MongoDB-Shell (mongosh) wechseln
docker exec -it m165_mongo mongosh
```

### 03 Quick Reference: Redis-Befehle (DML & Datenstrukturen)

#### 1. Basis-Befehle & Key-Management (Strings)

| Befehl                | Beschreibung                                                                | Beispiel              |
| --------------------- | --------------------------------------------------------------------------- | --------------------- |
| `SET <key> <val>`     | Speichert einen Schlüssel-Wert-Eintrag (überschreibt bestehende Werte).     | `SET user:1 "Matteo"` |
| `GET <key>`           | Liest den Wert eines Schlüssels aus (`(nil)` falls nicht vorhanden).        | `GET user:1`          |
| `DEL <key>`           | Löscht einen oder mehrere Schlüssel samt Wert.                              | `DEL user:1`          |
| `EXISTS <key>`        | Prüft, ob ein Schlüssel existiert (`1` = ja, `0` = nein).                   | `EXISTS user:1`       |
| `KEYS <pattern>`      | Sucht Schlüssel nach Muster (Achtung: in Produktion vermeiden, blockiert!). | `KEYS user:*`         |
| `FLUSHALL`            | Löscht **alle** Daten aus sämtlichen Redis-Datenbanken.                     | `FLUSHALL`            |
| `INCR` / `DECR <key>` | Erhöht oder verringert einen Ganzzahl-Wert atomar um 1.                     | `INCR page_views`     |

#### 2. Ablaufzeiten / Caching (Expirations / TTL)

| Befehl                    | Beschreibung                                                                           | Beispiel                   |
| ------------------------- | -------------------------------------------------------------------------------------- | -------------------------- |
| `EXPIRE <key> <sek>`      | Setzt eine Lebensdauer (_Time-To-Live_) in Sekunden; danach wird der Key gelöscht.     | `EXPIRE session:42 300`    |
| `TTL <key>`               | Zeigt die verbleibende Lebensdauer in Sekunden (`-1` = unbegrenzt, `-2` = abgelaufen). | `TTL session:42`           |
| `SETEX <key> <sek> <val>` | Kombiniert `SET` und `EXPIRE` in einem atomaren Schritt.                               | `SETEX otp:99 60 "849201"` |
| `PERSIST <key>`           | Entfernt das Ablaufdatum; der Schlüssel bleibt dauerhaft gespeichert.                  | `PERSIST session:42`       |

#### 3. Listen (Lists - Geordnete Elemente, doppelte Werte erlaubt)

| Befehl                        | Beschreibung                                                         | Beispiel               |
| ----------------------------- | -------------------------------------------------------------------- | ---------------------- |
| `LPUSH <key> <val>`           | Fügt ein Element am **Anfang** (links) der Liste ein.                | `LPUSH queue "Task A"` |
| `RPUSH <key> <val>`           | Fügt ein Element am **Ende** (rechts) der Liste ein.                 | `RPUSH queue "Task B"` |
| `LPOP` / `RPOP <key>`         | Entfernt und liefert das erste (links) bzw. letzte (rechts) Element. | `LPOP queue`           |
| `LRANGE <key> <start> <stop>` | Gibt einen Bereich der Liste aus (`0 -1` gibt alle Elemente zurück). | `LRANGE queue 0 -1`    |
| `LLEN <key>`                  | Gibt die aktuelle Anzahl Elemente in der Liste zurück.               | `LLEN queue`           |

#### 4. Mengen (Sets - Ungeordnete, eindeutige Elemente ohne Duplikate)

| Befehl                  | Beschreibung                                                    | Beispiel                    |
| ----------------------- | --------------------------------------------------------------- | --------------------------- |
| `SADD <key> <val>`      | Fügt ein oder mehrere eindeutige Elemente zum Set hinzu.        | `SADD tags "nosql" "redis"` |
| `SMEMBERS <key>`        | Gibt alle Elemente des Sets zurück.                             | `SMEMBERS tags`             |
| `SISMEMBER <key> <val>` | Prüft, ob ein Wert im Set enthalten ist (`1` = ja, `0` = nein). | `SISMEMBER tags "redis"`    |
| `SREM <key> <val>`      | Entfernt ein Element aus dem Set.                               | `SREM tags "nosql"`         |

#### 5. Hashes (Key-Value-Paare innerhalb eines Keys - ideal für Objekte)

| Befehl                     | Beschreibung                                                   | Beispiel                               |
| -------------------------- | -------------------------------------------------------------- | -------------------------------------- |
| `HSET <key> <field> <val>` | Setzt ein oder mehrere Felder (_Fields_) in einem Hash-Objekt. | `HSET modul:165 name "NoSQL" note 5.5` |
| `HGET <key> <field>`       | Liest den Wert eines einzelnen Feldes aus.                     | `HGET modul:165 name`                  |
| `HGETALL <key>`            | Gibt alle Felder und Werte des Hash-Objekts zurück.            | `HGETALL modul:165`                    |
| `HDEL <key> <field>`       | Löscht ein spezifisches Feld aus dem Hash.                     | `HDEL modul:165 note`                  |
| `HEXISTS <key> <field>`    | Prüft, ob ein bestimmtes Feld im Hash existiert.               | `HEXISTS modul:165 name`               |

### 04 Vergleich: Redis (Key-Value) vs. MongoDB Shell (Document-Store)

Um die DML-Befehle (_Data Manipulation Language_) aus beiden Unterlagen gegenüberzustellen:

| Operation               | Redis CLI (Key-Value / Hash)              | MongoDB Shell (`mongosh` - Document-Store)                       |
| ----------------------- | ----------------------------------------- | ---------------------------------------------------------------- |
| **DB / Kontext wählen** | `SELECT 0` (Nummerierte DBs 0-15)         | `use schule` (Wechselt/erstellt Datenbank)                       |
| **Datensatz einfügen**  | `HSET student:1 name "John" age 22`       | `db.students.insertOne({ name: "John", age: 22 })`               |
| **Mehrere einfügen**    | `MSET k1 "v1" k2 "v2"`                    | `db.students.insertMany([{ name: "Ana" }, { name: "Tim" }])`     |
| **Lesen / Filtern**     | `HGETALL student:1` _(nur über Key)_      | `db.students.find({ age: { $lt: 25 } })` _(Filter auf Felder)_   |
| **Aktualisieren**       | `HSET student:1 age 23`                   | `db.students.updateOne({ name: "John" }, { $set: { age: 23 } })` |
| **Löschen**             | `DEL student:1`                           | `db.students.deleteOne({ name: "John" })`                        |
| **Index erstellen**     | Automatisch Hash-Index auf Top-Level-Keys | `db.students.createIndex({ name: 1 })` (`1` = ASC, `-1` = DESC)  |

#### Wichtige Begriffe aus dem Artikel & den Videos

- **Key-Value:** Speicherung als eindeutiger Schlüssel (_Key_) mit zugehörigem Wert (_Value_). Schnellster Zugriff, aber keine Suche nach Werten ohne sekundäre Indizes.
- **Field (Feld):** In einem Redis-Hash oder JSON-Dokument der Name einer Eigenschaft (entspricht einer Spalte in SQL, z.B. `"age"`).
- **Document (Dokument):** In JSON/BSON strukturierter Datensatz in MongoDB (entspricht einer Zeile in SQL), der verschachtelte Objekte und Arrays enthalten kann und automatisch eine eindeutige `_id` erhält.
- **Collection:** Gruppierung von Dokumenten in MongoDB (entspricht einer Tabelle in SQL, jedoch ohne erzwungenes Schema).
- **Capped Collection:** Eine Collection in MongoDB mit fester Maximalgrösse (in Bytes oder Anzahl Dokumenten); sind die Grenzen erreicht, werden die ältesten Dokumente automatisch wie in einem Ringpuffer überschrieben.

### 05 Erwartete Lernergebnisse (165-1B)

- **In-Memory- und Key-Value-Konzepte verstehen:** Die Architektur von Redis, Persistenzmechanismen (RDB vs. AOF) sowie typische NoSQL-Indexstrukturen (Hash-Index, B-Tree, LSM-Tree, Inverted Index) erklären können.
- **Redis-Datenstrukturen und DML-Befehle anwenden:** Strings, TTL-Ablaufzeiten, Lists, Sets und Hashes über `redis-cli` bedienen und den Zugriff über eindeutige Keys mit dokumentbasierten Abfragen in MongoDB vergleichen können.

## 165-2A SideQuest: MongoDB Server (Docker) & Compass Setup

### 01 Docker Compose Setup

```yaml
services:
  mongodb:
    image: mongo:7
    container_name: m165_mongo
    restart: always
    environment:
      MONGO_INITDB_ROOT_USERNAME: root
      MONGO_INITDB_ROOT_PASSWORD: password
      MONGO_INITDB_DATABASE: modul165
    ports:
      - '27017:27017'
    volumes:
      - mongo_data:/data/db

volumes:
  mongo_data:
```

- **Container starten, Status und Logs prüfen:**
  - `docker compose up -d`
  - `docker compose ps`
  - `docker compose logs`
- **Container stoppen und neu starten:**
  - `docker compose down`
  - `docker compose up -d`
- **Connection String für MongoDB Compass:**
  - `mongodb://root:password@localhost:27017/?authMechanism=DEFAULT`

### 02 Alternative ohne Compose (Einzelcontainer & Volumes)

- **Laufende Container anzeigen:** `docker ps`
- **MongoDB Container starten:** `docker run -dp 27017:27017 -v local-mongo:/data/db --name local-mongo --restart=always mongo`
- **Docker Volumes anzeigen:** `docker volume ls`

### 03 MongoDB Shell (`mongosh`) & CRUD-Befehle

- **Mit Authentifizierung in die MongoDB Shell wechseln:**
  - `docker exec -it m165_mongo mongosh -u root -p password --authenticationDatabase admin`
- **Datenbank wählen oder anlegen:**
  - `use modul165`
- **Einzelnes Dokument einfügen:**
  - `db.dokumente.insertOne({ name: "Modul 165", subject: "NoSQL Datenbanken", aktiv: true })`
- **Mehrere Dokumente einfügen:**
  - `db.dokumente.insertMany([{ name: "Modul 164", subject: "Datenbanken in Betrieb nehmen", aktiv: true }, { name: "Modul 294", subject: "Frontend einer Webapplikation realisieren", aktiv: false }, { name: "Modul 347", subject: "Dienst mit Container anwenden", aktiv: true }, { name: "Modul 106", subject: "Datenbanken abfragen und bearbeiten", aktiv: false }])`
- **Dokumente abfragen:**
  - `db.dokumente.find()`
  - `db.dokumente.find({ aktiv: true })`
  - `db.dokumente.find({ name: "Modul 165" })`
- **Dokumente aktualisieren und löschen:**
  - `db.dokumente.updateOne({ name: "Modul 294" }, { $set: { aktiv: true } })`
  - `db.dokumente.deleteOne({ name: "Modul 106" })`

### 04 Erwartete Lernergebnisse (165-2A)

- **Installation von MongoDB Server mit Docker:** Einen MongoDB-Server containerisiert über Docker / Docker Compose inklusive Port-Mapping (`27017:27017`), Root-Authentifizierung und persistentem Volume (`mongo_data:/data/db`) in Betrieb nehmen können.
- **Installation und Verbindung mit MongoDB Compass (Client):** Den grafischen Client MongoDB Compass über die Connection-URI (`mongodb://root:password@localhost:27017/?authMechanism=DEFAULT`) mit dem lokalen Docker-Server verbinden sowie Datenbanken, Collections und JSON-Dokumente verwalten können.

## 165-2B SideQuest: MongoDB Shell (`mongosh`) & DML

### 01 Einführung & Grundlagen

**Die MongoDB Shell (`mongosh`)** ist der interaktive Kommandozeilen-Client von MongoDB zur Administration von Datenbanken, Benutzern, Collections und Dokumenten sowie zur Ausführung von DML-Befehlen (CRUD). Da `mongosh` im offiziellen `mongo`-Docker-Image bereits integriert ist, wird die Shell direkt im laufenden Container gestartet.

- **Database:** Container für Collections auf dem MongoDB-Server.
- **Collection:** Gruppierung von Dokumenten ohne erzwungenes starres Schema.
- **Document:** Datensatz aus Schlüssel-Wert-Paaren (JSON/BSON) mit eindeutiger `_id`.

### 02 Verbindung & Administration (`mongosh` in Docker)

- **Direkt in die integrierte `mongosh` im Container wechseln (mit Auth):**
  - `docker exec -it m165_mongo mongosh -u root -p password --authenticationDatabase admin`
- **Datenbank `DemoM165` anlegen und auswählen:**
  - `use DemoM165`
- **User in `DemoM165` anlegen, anzeigen und löschen:**
  - `db.createUser({ user: "adminDemo", pwd: "password123", roles: [{ role: "readWrite", db: "DemoM165" }] })`
  - `db.createUser({ user: "userNachbar", pwd: "password123", roles: [{ role: "readWrite", db: "DemoM165" }] })`
  - `db.getUsers()`
  - `db.dropUser("userNachbar")`
- **Mit einem neu erstellten User einloggen:**
  - `docker exec -it m165_mongo mongosh -u adminDemo -p password123 --authenticationDatabase DemoM165`

### 03 CRUD-Befehle & Abfragen (`mongosh`)

- **Collection erstellen und anzeigen:**
  - `db.createCollection("kurse")`
  - `show collections`
- **Einzelnes und mehrere Dokumente einfügen:**
  - `db.kurse.insertOne({ titel: "NoSQL Grundlagen", dauerStunden: 16, aktiv: true })`
  - `db.kurse.insertMany([{ titel: "Datenmodellierung", dauerStunden: 24, aktiv: true }, { titel: "Aggregation", dauerStunden: 12, aktiv: false }])`
- **Dokumente abfragen, filtern, projizieren und sortieren:**
  - `db.kurse.find()`
  - `db.kurse.find({ aktiv: true })`
  - `db.kurse.find({ dauerStunden: { $gte: 16 } })`
  - `db.kurse.find({ aktiv: true }, { titel: 1, dauerStunden: 1, _id: 0 })`
  - `db.kurse.find().sort({ dauerStunden: -1 }).limit(2)`
- **Dokumente aktualisieren und löschen:**
  - `db.kurse.updateOne({ titel: "Aggregation" }, { $set: { aktiv: true } })`
  - `db.kurse.deleteOne({ titel: "Aggregation" })`
- **Datenbank-Status und Löschen:**
  - `show dbs`
  - `db.stats()`
  - `db.dropDatabase()`

### 04 Erwartete Lernergebnisse (165-2B)

#### 1. MongoDB Client-Server (C/S) und passende Shell installieren

- **Umsetzung:** Der MongoDB-Server (`mongod`) wird containerisiert über Docker Compose gestartet (`docker compose up -d`) und über Port `27017` bereitgestellt. Da die MongoDB Shell (`mongosh`) im offiziellen `mongo`-Image bereits vorinstalliert ist, wird sie direkt im laufenden Container ausgeführt. Als grafischer Client verbindet sich zusätzlich MongoDB Compass auf `localhost:27017`.

```bash
docker compose up -d
docker exec -it m165_mongo mongosh -u root -p password --authenticationDatabase admin
```

#### 2. Mit der Shell User anlegen und löschen

- **Umsetzung:** Nach dem Wechsel in die gewünschte Datenbank (`use DemoM165`) werden Datenbankbenutzer mit `db.createUser()` samt Passwort und Rolle erstellt, mit `db.getUsers()` überprüft und bei Bedarf mit `db.dropUser()` wieder entfernt.

```javascript
use DemoM165

// User anlegen
db.createUser({
  user: "benutzer1",
  pwd: "password123",
  roles: [{ role: "readWrite", db: "DemoM165" }]
})

// User anzeigen und löschen
db.getUsers()
db.dropUser("benutzer1")
```

#### 3. Mit der Shell DB-Daten anlegen, abfragen und löschen

- **Umsetzung:** Eine Datenbank wird mit `use <name>` ausgewählt (und beim ersten Schreibvorgang physisch angelegt). Datensätze (Documents) werden als JSON/BSON-Objekte in Collections gespeichert (`insertOne` / `insertMany`), über Filter ausgelesen (`find`), aktualisiert (`updateOne`) und entfernt (`deleteOne`).

```javascript
use DemoM165

// Daten anlegen
db.kurse.insertOne({ titel: "NoSQL Grundlagen", dauerStunden: 16, aktiv: true })
db.kurse.insertMany([
  { titel: "Datenmodellierung", dauerStunden: 24, aktiv: true },
  { titel: "Aggregation", dauerStunden: 12, aktiv: false }
])

// Daten abfragen
db.kurse.find()
db.kurse.find({ aktiv: true })

// Daten löschen
db.kurse.deleteOne({ titel: "Aggregation" })
```

## 165-2C SideQuest: Benutzer- & Rollenverwaltung (DCL)

### 01 Einführung & Grundlagen (DCL & Sicherheit)

Die **Data Control Language (DCL)** umfasst in Datenbanksystemen alle Befehle zur Steuerung von Zugriffsberechtigungen sowie zur Verwaltung von Benutzern und Rollen.

#### Grundbegriffe der Zugriffskontrolle

- **Authentifizierung (Authentication):** Überprüfung der Identität eines Benutzers beim Verbindungsaufbau (z.B. via Benutzername und Passwort gegen eine `authenticationDatabase`).
- **Autorisierung (Authorization):** Prüfung, welche Aktionen (`find`, `insert`, `update`, `remove`) ein authentifizierter Benutzer auf welchen Ressourcen (Datenbank, Collection) ausführen darf.
- **Benutzer (User):** Konto zur Anmeldung an der Datenbank, dem eine oder mehrere Rollen zugewiesen sind.
- **Rolle (Role):** Bündelung von Berechtigungen (_Privileges_). Statt Rechte einzeln pro Benutzer zu vergeben, werden Rechte einer Rolle zugewiesen und Benutzer dieser Rolle zugeordnet (RBAC - _Role-Based Access Control_).
- **Zugriffsmatrix:** Tabellarische Übersicht, welche Rolle/Benutzergruppe auf welche Datenbank-Ressourcen lesend, schreibend oder administrativ zugreifen darf.

#### Vordefinierte Rollen (Built-in Roles) in MongoDB

| Kategorie             | Rollenbezeichnung                                     | Berechtigungsumfang                                                              |
| --------------------- | ----------------------------------------------------- | -------------------------------------------------------------------------------- |
| **Datenbank-User**    | `read`, `readWrite`                                   | Lesen bzw. Lesen und Schreiben auf Nicht-System-Collections einer DB.            |
| **DB-Administration** | `dbAdmin`, `userAdmin`, `dbOwner`                     | Index-/Schema-Verwaltung, Userverwaltung oder Vollzugriff auf eine DB.           |
| **Cluster & Backup**  | `clusterAdmin`, `clusterMonitor`, `backup`, `restore` | Verwaltung von Replikation/Sharding sowie Datensicherung und -wiederherstellung. |
| **Superuser**         | `readAnyDatabase`, `readWriteAnyDatabase`, `root`     | Datenbankübergreifende Rechte bis hin zum uneingeschränkten Systemzugriff.       |

### 02 DCL-Befehle: Rollenverwaltung (`mongosh` in Docker)

- **Mit Root-Rechten in die integrierte `mongosh` wechseln:**
  - `docker exec -it m165_mongo mongosh -u root -p password --authenticationDatabase admin`
- **Zieldatenbank auswählen:**
  - `use diagnosedaten`
- **Benutzerdefinierte Rollen erstellen (`Arzt` mit Schreib-/Leserecht, `Forscher` nur Leserecht):**
  - `db.createRole({ role: "Arzt", privileges: [{ resource: { db: "diagnosedaten", collection: "diagnosen" }, actions: ["find", "insert", "update", "remove"] }], roles: [] })`
  - `db.createRole({ role: "Forscher", privileges: [{ resource: { db: "diagnosedaten", collection: "diagnosen" }, actions: ["find"] }], roles: [] })`
- **Rollen anzeigen, anpassen und löschen:**
  - `db.getRoles({ showPrivileges: true })`
  - `db.grantPrivilegesToRole("Forscher", [{ resource: { db: "diagnosedaten", collection: "studien" }, actions: ["find"] }])`
  - `db.revokePrivilegesFromRole("Forscher", [{ resource: { db: "diagnosedaten", collection: "studien" }, actions: ["find"] }])`
  - `db.dropRole("Forscher")`

### 03 DCL-Befehle: Benutzerverwaltung (`mongosh` in Docker)

- **Benutzer anlegen und Rollen zuweisen:**
  - `db.createUser({ user: "Dr. Hans Egli", pwd: "ArztPassword123!", customData: { funktion: "Arzt" }, roles: [{ role: "Arzt", db: "diagnosedaten" }] })`
  - `db.createUser({ user: "Prof. Dr. Heinz Müller", pwd: "ForscherPassword123!", customData: { funktion: "Forscher" }, roles: [{ role: "Forscher", db: "diagnosedaten" }] })`
- **Benutzer anzeigen und prüfen:**
  - `db.getUsers()`
  - `db.getUser("Dr. Hans Egli")`
- **Benutzerdaten oder Rollen ändern:**
  - `db.updateUser("Dr. Hans Egli", { pwd: "NeuesArztPassword456!", customData: { funktion: "Leitender Arzt" } })`
  - `db.grantRolesToUser("Dr. Hans Egli", [{ role: "read", db: "diagnosedaten" }])`
  - `db.revokeRolesFromUser("Dr. Hans Egli", [{ role: "read", db: "diagnosedaten" }])`
- **Benutzer löschen:**
  - `db.dropUser("Prof. Dr. Heinz Müller")`
- **Login mit neu erstelltem Benutzer testen:**
  - `docker exec -it m165_mongo mongosh -u "Dr. Hans Egli" -p "NeuesArztPassword456!" --authenticationDatabase diagnosedaten`

### 04 Aufgabenstellung & Fragenbeantwortung (1-6)

#### 1. Welche vordefinierten Rollen (Built-in Roles) gibt es in MongoDB?

MongoDB stellt standardmässig verschiedene vordefinierte Rollen bereit, die auf Datenbank- oder Cluster-Ebene zugewiesen werden können:

- **Datenbank-Benutzerrollen:**
  - `read`: Darf Daten in allen Nicht-System-Collections einer Datenbank lesen.
  - `readWrite`: Darf Daten lesen und schreiben (einfügen, ändern, löschen) in allen Nicht-System-Collections einer Datenbank.
- **Datenbank-Administrationsrollen:**
  - `dbAdmin`: Administrative Aufgaben (Indizes erstellen, Statistiken abrufen, Schema-Validierung), aber kein direkter Zugriff auf Benutzerdaten.
  - `userAdmin`: Darf Benutzer und Rollen in der jeweiligen Datenbank erstellen und verwalten.
  - `dbOwner`: Kombiniert `readWrite`, `dbAdmin` und `userAdmin` für eine Datenbank.
- **Cluster- & Backup-Rollen:**
  - `clusterAdmin`, `clusterManager`, `clusterMonitor`, `hostManager` (für Replikation, Sharding und Server-Überwachung).
  - `backup`, `restore` (für Datensicherung und Wiederherstellung).
- **Datenbankübergreifende & Superuser-Rollen:**
  - `readAnyDatabase`, `readWriteAnyDatabase`, `userAdminAnyDatabase`, `dbAdminAnyDatabase`
  - `root`: Vollzugriff auf alle Datenbanken und Cluster-Funktionen.

#### 2. Müssen überflüssige vordefinierte Rollen gelöscht werden? Wie lautet der Löschbefehl?

- **Nein:** Vordefinierte Rollen (_Built-in Roles_) müssen **nicht** gelöscht werden und lassen sich in MongoDB auch gar nicht löschen, da sie fest im System verankert sind. Solange eine Rolle keinem Benutzer zugewiesen ist, gewährt sie keinerlei Zugriff.
- **Befehl zum Löschen selbst erstellter Rollen:** Nur benutzerdefinierte Rollen (_User-Defined Roles_) können gelöscht werden. Der Befehl dafür lautet:

```javascript
db.dropRole('rollenname');
```

#### 3. Brauchen wir eine neue Rolle, wenn nur der Arzt schreiben darf? (Erstellung der Rollen `Arzt` und `Forscher`)

- **Einordnung:**
  - Wenn sich die Berechtigung auf die **gesamte Datenbank** `diagnosedaten` bezieht, würden theoretisch die vordefinierten Rollen `readWrite` (für den Arzt) und `read` (für den Forscher) ausreichen.
  - Eine **neue benutzerdefinierte Rolle** wird dann zwingend benötigt, wenn Berechtigungen **feingranularer** gesteuert werden sollen (z.B. der Arzt darf _nur_ in der Collection `diagnosen` schreiben, andere Collections wie `patienten_stammdaten` aber nur lesen) oder wenn sprechende Fachrollen gemäss Rollenkonzept abgebildet werden sollen.
- **Erstellung der Rollen `Arzt` und `Forscher` in `diagnosedaten`:**

```javascript
use diagnosedaten

db.createRole({
  role: "Arzt",
  privileges: [
    {
      resource: { db: "diagnosedaten", collection: "diagnosen" },
      actions: ["find", "insert", "update", "remove"]
    }
  ],
  roles: []
})

db.createRole({
  role: "Forscher",
  privileges: [
    {
      resource: { db: "diagnosedaten", collection: "diagnosen" },
      actions: ["find"]
    }
  ],
  roles: []
})
```

#### 4. Benutzer `"Dr. Hans Egli"` (Arzt) und `"Prof. Dr. Heinz Müller"` (Forscher) erstellen

```javascript
use diagnosedaten

db.createUser({
  user: "Dr. Hans Egli",
  pwd: "ArztPassword123!",
  customData: { funktion: "Arzt", abteilung: "Innere Medizin" },
  roles: [{ role: "Arzt", db: "diagnosedaten" }]
})

db.createUser({
  user: "Prof. Dr. Heinz Müller",
  pwd: "ForscherPassword123!",
  customData: { funktion: "Forscher", institut: "Klinische Forschung" },
  roles: [{ role: "Forscher", db: "diagnosedaten" }]
})
```

#### 5. Benutzerdaten ändern

Mit `db.updateUser()` lassen sich Passwort, `customData` oder die zugewiesenen Rollen anpassen (Hinweis: Das Array `roles` überschreibt bei `updateUser` die bisherigen Rollen vollständig; für einzelne Ergänzungen gibt es `db.grantRolesToUser()`):

```javascript
use diagnosedaten

db.updateUser("Dr. Hans Egli", {
  pwd: "NeuesArztPassword456!",
  customData: { funktion: "Leitender Arzt", abteilung: "Kardiologie" }
})
```

#### 6. Einen Benutzer löschen

```javascript
use diagnosedaten

db.dropUser("Prof. Dr. Heinz Müller")
```

### 05 Erwartete Lernergebnisse (165-2C)

#### 1. Den Bedarf an Rollen ermitteln

- **Umsetzung:** Zuerst wird geprüft, welche Personengruppen welche Aktionen auf welchen Ressourcen ausführen müssen (Zugriffsmatrix nach dem _Least-Privilege_-Prinzip).
  - Reichen globale Datenbankrechte (`read` oder `readWrite` auf der gesamten DB), genügen die vordefinierten _Built-in Roles_.
  - Müssen Berechtigungen auf **einzelne Collections oder bestimmte Aktionen** eingeschränkt werden (z.B. ein Arzt darf `diagnosen` lesen und schreiben, ein Forscher darf `diagnosen` ausschliesslich lesen und keine anderen Collections verändern), werden eigene _User-Defined Roles_ (`Arzt`, `Forscher`) definiert.

#### 2. In MongoDB Rollen erstellen, anpassen und löschen

- **Umsetzung:** Benutzerdefinierte Rollen bündeln konkrete Berechtigungen (`privileges` bestehend aus `resource` und `actions`) sowie optional geerbte Rollen (`roles`). Sie werden mit `db.createRole()` angelegt, über `db.grantPrivilegesToRole()` / `db.revokePrivilegesFromRole()` bzw. `db.updateRole()` angepasst und mit `db.dropRole()` gelöscht (vordefinierte Systemrollen lassen sich nicht löschen).

```javascript
use diagnosedaten

// Rollen erstellen
db.createRole({
  role: "Arzt",
  privileges: [
    {
      resource: { db: "diagnosedaten", collection: "diagnosen" },
      actions: ["find", "insert", "update", "remove"]
    }
  ],
  roles: []
})

db.createRole({
  role: "Forscher",
  privileges: [
    {
      resource: { db: "diagnosedaten", collection: "diagnosen" },
      actions: ["find"]
    }
  ],
  roles: []
})

// Rolle anpassen (Privileg hinzufügen / entziehen)
db.grantPrivilegesToRole("Forscher", [
  { resource: { db: "diagnosedaten", collection: "studien" }, actions: ["find"] }
])
db.revokePrivilegesFromRole("Forscher", [
  { resource: { db: "diagnosedaten", collection: "studien" }, actions: ["find"] }
])

// Rolle löschen
db.dropRole("Forscher")
```

#### 3. Benutzer in MongoDB verwalten

- **Umsetzung:** Jedem Benutzer wird beim Erstellen über `db.createUser()` die passende Rolle zugewiesen. Bestehende Konten lassen sich jederzeit einsehen (`db.getUsers()`), in Passwort, Metadaten oder Rollen ändern (`db.updateUser()`, `db.grantRolesToUser()`, `db.revokeRolesFromUser()`) und bei Austritt oder Nichtgebrauch mit `db.dropUser()` entfernen.

```javascript
use diagnosedaten

// Benutzer erstellen
db.createUser({
  user: "Dr. Hans Egli",
  pwd: "ArztPassword123!",
  customData: { funktion: "Arzt" },
  roles: [{ role: "Arzt", db: "diagnosedaten" }]
})

db.createUser({
  user: "Prof. Dr. Heinz Müller",
  pwd: "ForscherPassword123!",
  customData: { funktion: "Forscher" },
  roles: [{ role: "Forscher", db: "diagnosedaten" }]
})

// Benutzerdaten und Rollen anpassen
db.updateUser("Dr. Hans Egli", {
  pwd: "NeuesArztPassword456!",
  customData: { funktion: "Leitender Arzt" }
})
db.grantRolesToUser("Dr. Hans Egli", [{ role: "read", db: "diagnosedaten" }])
db.revokeRolesFromUser("Dr. Hans Egli", [{ role: "read", db: "diagnosedaten" }])

// Benutzer anzeigen und löschen
db.getUsers()
db.dropUser("Prof. Dr. Heinz Müller")
```

## 165-3A SideQuest: Datenmodellierung in NoSQL (MongoDB)

### 01 Einführung & Grundlagen

Bei der Migration von einer relationalen Datenbank (MySQL) auf eine dokumentorientierte NoSQL-Datenbank (MongoDB) stehen zwei grundlegende Modellierungsansätze zur Auswahl:

- **Embedded Data Models (Denormalisierung):** Zusammengehörige Entitäten werden direkt als verschachtelte Subdokumente oder Arrays im Hauptdokument gespeichert. Eingebettete Subdokumente benötigen keine eigene `_id`.
  - _Vorteil:_ Alle benötigten Daten werden in einem einzigen Lese- oder Schreibzugriff geladen (hohe Performance, keine Joins nötig).
  - _Einsatz:_ 1:1-Beziehungen sowie 1:n-Beziehungen, bei denen die Kind-Elemente gemeinsam mit dem Eltern-Objekt abgefragt werden und nicht unbegrenzt wachsen.
- **Normalized Data Models (Referenzierung):** Entitäten werden auf separate Collections aufgeteilt und über ihre jeweiligen `_id`-Werte verknüpft (analog zu Fremdschlüsseln in SQL).
  - _Vorteil:_ Verhindert Datenredundanz und Update-Anomalien bei häufig geänderten Stammdaten sowie unbegrenzt wachsenden Arrays.
  - _Einsatz:_ Komplexe m:n-Beziehungen, eigenständige Hauptentitäten und Datenmengen mit starkem Wachstum.

### 02 Analyse des ERD & Designentscheidung (Edugame AG)

Das bestehende MySQL-ERD der **Edugame AG** (8 Tabellen) wurde für MongoDB in ein **hybrides Datenmodell** mit **3 Collections** (`users`, `games`, `reviews`) überführt:

#### 1. Eingebettete Relationen (Embedded)

- **`PaymentInformation` und `PaymentMethod` in `users`:**
  - _Begründung:_ Ein Benutzer besitzt maximal eine Zahlungsinformation (1:0..1-Beziehung), welche ohne den zugehörigen Benutzer keinen Sinn ergibt. `PaymentMethod` ist eine kleine Lookup-Tabelle (`methodId`, `name`), die sich kaum ändert. Beim Checkout stehen damit alle Benutzer- und Zahlungsdaten in einem einzigen Lesezugriff bereit.
- **`GameLibraryEntry` als Array (`gameLibrary`) in `users`:**
  - _Begründung:_ Die Spielebibliothek eines Spielers wird fast ausschliesslich gemeinsam mit seinem Profil abgerufen. Durch ein Array aus Objekten (`libentryId`, `gameId`, `dateOfEntry`) entfällt die relationale Zwischentabelle, während über `gameId` lediglich auf das Spiel referenziert wird.
- **`GameType` und `Publisher` in `games`:**
  - _Begründung:_ Beide Entitäten sind reine Stammdaten-/Lookup-Tabellen mit nur einem sprechenden Attribut (`name`). Ein Spiel hat genau einen Typ und einen Publisher. Das direkte Einbetten als Subdokument (`type`, `publisher`) erspart zwei zusätzliche Lesezugriffe pro Spielabfrage.

#### 2. Relational belassene Relationen (Normalized / Referenced)

- **`users` und `games` als eigenständige Collections:**
  - _Begründung:_ Zwischen Benutzern und Spielen besteht eine m:n-Beziehung. Würde das gesamte `Game`-Dokument in jeden `User` eingebettet, entstünden massive Datenduplikate und hoher Update-Aufwand bei Änderungen an Spielinformationen.
- **`reviews` als eigene Collection (mit `userId` und `gameId`):**
  - _Begründung:_ Ein Spiel kann sehr viele Bewertungen erhalten. Ein eingebettetes Array innerhalb von `games` würde unkontrolliert wachsen (Gefahr für das 16-MB-Dokumentlimit in MongoDB) und bei jedem neuen Review das gesamte Spiel-Dokument neu schreiben. Als eigene Collection lassen sich Bewertungen zudem unabhängig filtern, sortieren und paginieren.

### 03 Beispiel `.mongodb`-Dateien je Collection

#### `users.mongodb`

```javascript
use('edugame');

db.users.insertMany([
  {
    _id: 1,
    username: 'm4tt3o',
    email: 'matteo@edugame.ch',
    paymentInformation: {
      paymentId: 501,
      street: 'Bahnhofstrasse',
      buildingNo: '12',
      zipCode: '8001',
      country: 'CH',
      paymentMethod: {
        methodId: 1,
        name: 'Kreditkarte',
      },
    },
    gameLibrary: [
      {
        libentryId: 9001,
        gameId: 1,
        dateOfEntry: ISODate('2026-01-10T14:30:00Z'),
      },
      {
        libentryId: 9002,
        gameId: 2,
        dateOfEntry: ISODate('2026-03-05T18:15:00Z'),
      },
    ],
  },
  {
    _id: 2,
    username: 'pixel_anna',
    email: 'anna@edugame.ch',
    paymentInformation: {
      paymentId: 502,
      street: 'Technoparkstrasse',
      buildingNo: '1',
      zipCode: '8406',
      country: 'CH',
      paymentMethod: {
        methodId: 2,
        name: 'TWINT',
      },
    },
    gameLibrary: [
      {
        libentryId: 9003,
        gameId: 1,
        dateOfEntry: ISODate('2026-02-20T09:45:00Z'),
      },
    ],
  },
]);
```

#### `games.mongodb`

```javascript
use('edugame');

db.games.insertMany([
  {
    _id: 1,
    name: 'CyberQuest 2077',
    description: 'Futuristisches Open-World-Action-RPG.',
    releaseDate: ISODate('2025-11-15T00:00:00Z'),
    type: {
      typeId: 10,
      name: 'Action-RPG',
    },
    publisher: {
      publisherId: 100,
      name: 'Nova Interactive',
    },
  },
  {
    _id: 2,
    name: 'Alpine Tactics',
    description: 'Rundenbasiertes Strategiespiel in den Schweizer Alpen.',
    releaseDate: ISODate('2026-03-01T00:00:00Z'),
    type: {
      typeId: 20,
      name: 'Strategy',
    },
    publisher: {
      publisherId: 101,
      name: 'Helvetia Games',
    },
  },
]);
```

#### `reviews.mongodb`

```javascript
use('edugame');

db.reviews.insertMany([
  {
    _id: 1,
    userId: 1,
    gameId: 1,
    score: 5,
    feedback: 'Starkes Gameplay und flüssige Performance.',
  },
  {
    _id: 2,
    userId: 2,
    gameId: 1,
    score: 4,
    feedback: 'Sehr gute Story, kleinere UI-Schwächen.',
  },
  {
    _id: 3,
    userId: 1,
    gameId: 2,
    score: 5,
    feedback: 'Taktisch extrem tiefgründig.',
  },
]);
```

### 04 Verwendete Commands & Erklärung (`Docker` & `mongosh`)

Die bestehende `docker-compose.yml` bleibt unverändert. Folgende Befehle werden zur Einrichtung und Überprüfung der Datenbank verwendet:

| Befehl                                                                                  | Funktion / Zweck                                                                                                                          |
| --------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------- |
| `docker compose up -d`                                                                  | Startet den bestehenden MongoDB-Container (`m165_mongo`) im Hintergrund (Detached Mode), falls er noch nicht läuft.                       |
| `docker exec -it m165_mongo mongosh -u root -p password --authenticationDatabase admin` | Öffnet eine interaktive MongoDB-Shell (`mongosh`) im laufenden Container und authentifiziert sich als `root` gegen die `admin`-Datenbank. |
| `use edugame`                                                                           | Wechselt in die Datenbank `edugame` (wird beim ersten Schreibzugriff automatisch physisch erstellt).                                      |
| `db.dropDatabase()`                                                                     | Löscht die aktuell ausgewählte Datenbank vollständig, um für einen sauberen Neuaufbau ohne doppelte `_id`s zu sorgen.                     |
| `db.<collection>.insertMany([...])`                                                     | Fügt mehrere JSON/BSON-Dokumente gleichzeitig in die jeweilige Collection (`games`, `users`, `reviews`) ein und legt diese dabei an.      |
| `ISODate("...")`                                                                        | Wandelt einen ISO-8601-Zeitstempel-String in ein natives MongoDB-`Date`-Objekt um (für `releaseDate` und `dateOfEntry`).                  |
| `show collections`                                                                      | Listet alle vorhandenen Collections innerhalb der aktuellen Datenbank `edugame` auf (`games`, `reviews`, `users`).                        |
| `db.<collection>.find().pretty()`                                                       | Liest alle Dokumente einer Collection aus und gibt sie formatiert im Terminal aus.                                                        |

### 05 Erwartete Lernergebnisse (165-3A - HANOK 2.1)

- **Elemente eines NoSQL-DBMS zur Umsetzung eines Datenmodells in ein physisches Datenbankschema kennen:**
- Ein relationales ER-Diagramm (Tabellen, Primär-/Fremdschlüssel, Zwischentabellen) lässt sich in MongoDB über **Databases**, **Collections** und strukturierte **JSON/BSON-Dokumente** abbilden.
- Jedes Hauptdokument besitzt eine eindeutige **`_id`** (hier bewusst als numerische ID modelliert), über die Collections miteinander verknüpft werden können.
- Durch die Kombination aus **Embedding** (Subdokumente und Arrays für 1:1- und begrenzte 1:n-Beziehungen ohne eigene `_id`) und **Referencing** (normalisierte Collections mit ID-Verweisen für m:n-Beziehungen und stark wachsende Daten) entsteht ein performantes und redundanzarmes physisches Schema.

## 165-3B SideQuest: MongoDB Grundbefehle & CRUD-Operationen

### 01 Einführung & Gegenüberstellung: SQL vs. MongoDB (`mongosh`)

Während relationale Datenbanken auf deklaratives SQL setzen, verwendet MongoDB eine JavaScript-basierte Methoden-Syntax über das globale Datenbankobjekt `db`. Datenbanken und Collections werden in MongoDB implizit erstellt, sobald das erste Dokument eingefügt wird.

#### 1. Datenbank- & Collection-Verwaltung (DDL)

| Operation                       | SQL-Befehl                        | MongoDB-Befehl (`mongosh`)                       |
| ------------------------------- | --------------------------------- | ------------------------------------------------ |
| **Alle Datenbanken anzeigen**   | `SHOW DATABASES;`                 | `show dbs`                                       |
| **Datenbank erstellen/wählen**  | `CREATE DATABASE db;` / `USE db;` | `use <datenbankname>`                            |
| **Tabellen/Collections zeigen** | `SHOW TABLES;`                    | `show collections`                               |
| **Datenbank löschen**           | `DROP DATABASE db;`               | `db.dropDatabase()`                              |
| **Tabelle/Collection anlegen**  | `CREATE TABLE tab (...);`         | `db.createCollection("<name>")` oder `insertOne` |
| **Tabelle/Collection löschen**  | `DROP TABLE tab;`                 | `db.<collection>.drop()`                         |

#### 2. CRUD-Operationen (DML)

| Operation                 | SQL-Befehl                               | MongoDB-Befehl (`mongosh`)                         |
| ------------------------- | ---------------------------------------- | -------------------------------------------------- |
| **Create (1 Dokument)**   | `INSERT INTO tab (a, b) VALUES (1, 2);`  | `db.<col>.insertOne({ a: 1, b: 2 })`               |
| **Create (Mehrere)**      | `INSERT INTO tab VALUES (...), (...);`   | `db.<col>.insertMany([{ a: 1 }, { a: 2 }])`        |
| **Read (Alle)**           | `SELECT * FROM tab;`                     | `db.<col>.find()`                                  |
| **Read (Erster Treffer)** | `SELECT * FROM tab WHERE a = 1 LIMIT 1;` | `db.<col>.findOne({ a: 1 })`                       |
| **Update (1 Dokument)**   | `UPDATE tab SET b = 3 WHERE a = 1;`      | `db.<col>.updateOne({ a: 1 }, { $set: { b: 3 } })` |
| **Update (Mehrere)**      | `UPDATE tab SET b = 3;`                  | `db.<col>.updateMany({}, { $set: { b: 3 } })`      |
| **Delete (1 Dokument)**   | `DELETE FROM tab WHERE a = 1 LIMIT 1;`   | `db.<col>.deleteOne({ a: 1 })`                     |
| **Delete (Alle)**         | `DELETE FROM tab;`                       | `db.<col>.deleteMany({})`                          |

> **Wichtige Hinweise zu MongoDB-CRUD:**
>
> - Methoden mit `One` (`findOne`, `updateOne`, `deleteOne`) bearbeiten immer nur das **erstbeste** Dokument, das auf den Filter passt - daher idealerweise über die eindeutige `_id` filtern.
> - Mit dem Update-Operator **`$set`** lassen sich sowohl bestehende Felder ändern als auch **neue Felder dynamisch hinzufügen**.

### 02 Umsetzung der Aufgabenstellung (`m165_sq3b`)

Die bestehende `docker-compose.yml` bleibt unverändert. Nach dem Wechsel in die `mongosh` (`docker exec -it m165_mongo mongosh -u root -p password --authenticationDatabase admin`) wurden die Schritte 2 bis 10 wie folgt umgesetzt:

#### Schritt 2-4: Datenbank `m165_sq3b` und Collection `games` mit 5 Datensätzen anlegen

```javascript
use m165_sq3b

db.games.insertMany([
  { _id: 1, name: "CyberQuest 2077", releaseDate: ISODate("2025-11-15T00:00:00Z") },
  { _id: 2, name: "Alpine Tactics", releaseDate: ISODate("2026-03-01T00:00:00Z") },
  { _id: 3, name: "Neon Drift", releaseDate: ISODate("2024-08-20T00:00:00Z") },
  { _id: 4, name: "Pixel Dungeon", releaseDate: ISODate("2023-05-10T00:00:00Z") },
  { _id: 5, name: "Starforge", releaseDate: ISODate("2026-09-12T00:00:00Z") }
])
```

#### Schritt 5-7: Feld `description` ergänzen, ID 1 beschreiben und ID 4 löschen

```javascript
// 5. Alle Dokumente um das Feld 'description' erweitern
db.games.updateMany({}, { $set: { description: null } });

// 6. Datensatz mit _id: 1 beschreiben
db.games.updateOne({ _id: 1 }, { $set: { description: 'Futuristisches Open-World-Action-RPG.' } });

// 7. Datensatz mit _id: 4 löschen
db.games.deleteOne({ _id: 4 });
```

#### Schritt 8-9: Dokumente ohne Beschreibung mit `visible: false` markieren & mit `$ne` filtern

```javascript
// 8. Allen Datensätzen ohne Beschreibung 'visible: false' hinzufügen
db.games.updateMany(
  {
    $or: [{ description: null }, { description: '' }, { description: { $exists: false } }],
  },
  { $set: { visible: false } }
);

// 9. Alle Datensätze anzeigen, bei denen 'visible' NICHT false ist ($ne = not equals)
// (Liefert Dokument _id: 1 zurück, da dort das Feld 'visible' nicht false ist)
db.games.find({ visible: { $ne: false } });
```

#### Schritt 10: Restliche Collections (`users`, `reviews`) aus SideQuest 3a anlegen

```javascript
db.users.insertMany([
  {
    _id: 1,
    username: 'm4tt3o',
    email: 'matteo@edugame.ch',
    paymentInformation: {
      paymentId: 501,
      street: 'Bahnhofstrasse',
      buildingNo: '12',
      zipCode: '8001',
      country: 'CH',
      paymentMethod: { methodId: 1, name: 'Kreditkarte' },
    },
    gameLibrary: [
      {
        libentryId: 9001,
        gameId: 1,
        dateOfEntry: ISODate('2026-01-10T14:30:00Z'),
      },
      {
        libentryId: 9002,
        gameId: 2,
        dateOfEntry: ISODate('2026-03-05T18:15:00Z'),
      },
    ],
  },
  {
    _id: 2,
    username: 'pixel_anna',
    email: 'anna@edugame.ch',
    paymentInformation: {
      paymentId: 502,
      street: 'Technoparkstrasse',
      buildingNo: '1',
      zipCode: '8406',
      country: 'CH',
      paymentMethod: { methodId: 2, name: 'TWINT' },
    },
    gameLibrary: [
      {
        libentryId: 9003,
        gameId: 1,
        dateOfEntry: ISODate('2026-02-20T09:45:00Z'),
      },
    ],
  },
]);

db.reviews.insertMany([
  {
    _id: 1,
    userId: 1,
    gameId: 1,
    score: 5,
    feedback: 'Starkes Gameplay und flüssige Performance.',
  },
  {
    _id: 2,
    userId: 2,
    gameId: 1,
    score: 4,
    feedback: 'Sehr gute Story, kleinere UI-Schwächen.',
  },
  {
    _id: 3,
    userId: 1,
    gameId: 2,
    score: 5,
    feedback: 'Taktisch extrem tiefgründig.',
  },
]);
```

### 03 Verwendete Commands & Erklärung

| Befehl / Operator                                                                       | Funktion / Zweck                                                                                                                                           |
| --------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `docker compose up -d`                                                                  | Startet den bestehenden MongoDB-Container (`m165_mongo`) im Hintergrund.                                                                                   |
| `docker exec -it m165_mongo mongosh -u root -p password --authenticationDatabase admin` | Öffnet die interaktive MongoDB-Shell (`mongosh`) mit Root-Authentifizierung.                                                                               |
| `use m165_sq3b`                                                                         | Wechselt in die Datenbank `m165_sq3b` und legt diese beim ersten Schreibbefehl automatisch an.                                                             |
| `db.games.insertMany([...])`                                                            | Erstellt die Collection `games` implizit und fügt mehrere Dokumente inklusive eigener numerischer `_id` ein.                                               |
| `db.games.updateMany({}, { $set: { ... } })`                                            | Aktualisiert alle Dokumente einer Collection (leeres Filterobjekt `{}`) und fügt über `$set` neue Felder hinzu.                                            |
| `db.games.updateOne({ _id: 1 }, { $set: { ... } })`                                     | Aktualisiert gezielt das einzelne Dokument mit `_id: 1`.                                                                                                   |
| `db.games.deleteOne({ _id: 4 })`                                                        | Entfernt gezielt das Dokument mit `_id: 4` aus der Collection.                                                                                             |
| `db.games.find({ visible: { $ne: false } })`                                            | Filtert Dokumente mithilfe des Vergleichsoperators **`$ne`** (_not equals_); gibt auch Dokumente zurück, bei denen das Feld `visible` gar nicht existiert. |

### 04 Erwartete Lernergebnisse (165-3B - HANOK 2.1 & 2.2)

- **Elemente eines NoSQL-DBMS & DDL-Befehle anwenden (HANOK 2.1 & 2.2):** Datenbanken (`use <db>`, `db.dropDatabase()`) und Collections (`show collections`, `db.<col>.drop()`, implizite Erstellung via `insertOne`/`insertMany`) in MongoDB verwalten sowie das physische Schema durch dynamische Felder (`$set`) flexibel anpassen.
- **CRUD-Operationen sicher in der MongoDB-Shell ausführen:** Datensätze über `insertOne`/`insertMany` einpflegen, mit `find`/`findOne` und Vergleichsoperatoren wie `$ne` oder `$or` gezielt suchen, über `updateOne`/`updateMany` mutieren und mit `deleteOne`/`deleteMany` löschen.

## 165-4A SideQuest: Datenimport & -export (`mongoimport` & `mongoexport`)

### 01 Einführung & Grundlagen

**Die MongoDB Database Tools** stellen eigenständige Kommandozeilen-Werkzeuge für den Datenaustausch, die Sicherung und die Diagnose von MongoDB-Instanzen bereit (offizielle Dokumentation: _MongoDB Database Tools Documentation_). Im offiziellen Docker-Image (`mongo:7`) sind diese Werkzeuge bereits vorinstalliert und lassen sich direkt im laufenden Container (`m165_mongo`) ausführen.

- **`mongoimport`:** Importiert strukturierte Daten aus JSON-, NDJSON-, CSV- oder TSV-Dateien in eine MongoDB-Collection. Existieren Zieldatenbank oder Ziel-Collection noch nicht, werden beide automatisch erstellt.
- **`mongoexport`:** Exportiert den Inhalt einer MongoDB-Collection in eine menschenlesbare JSON- oder CSV-Datei.
- **NDJSON (_Newline Delimited JSON_):** Standardformat für den Massenaustausch in MongoDB. Jede Zeile der Datei repräsentiert ein eigenständiges, gültiges JSON-Dokument ohne umschliessendes Array (`[...]`).

#### Aufbau von `world_data.json`

- **Format & Umfang:** Die Datei liegt im NDJSON-Format vor und umfasst **232 Dokumente** (Länder von `ABW` bis `ZWE`).
- **Attributstruktur:** Jedes Dokument enthält die Felder `area`, `name`, `cities` (Array aus eingebetteten Stadt-Objekten), `capital`, `continent`, `population` und `country_code`. Ein explizites `_id`-Feld ist nicht vorhanden.

### 02 Umsetzung der Aufgabenstellung (`world_data`)

#### 1. Erstmaliger Import von `world_data.json` in `world_data.data`

```bash
docker cp ./json/world_data.json m165_mongo:/tmp/world_data.json
docker compose exec mongodb mongoimport -u root -p password --authenticationDatabase admin --db world_data --collection data --file /tmp/world_data.json
```

**Konsolenausgabe & Ergebnis:**

```text
connected to: mongodb://localhost/
232 document(s) imported successfully. 0 document(s) failed to import.
```

Alle 232 Datensätze wurden fehlerfrei in die Datenbank `world_data` und die Collection `data` importiert.

#### 2. Export in `world_export.json` & Vergleich mit `world_data.json`

```bash
docker compose exec mongodb mongoexport -u root -p password --authenticationDatabase admin --db world_data --collection data --out /tmp/world_export.json
docker cp m165_mongo:/tmp/world_export.json ./json/SQ4A/world_export.json
```

**Konsolenausgabe:**

```text
connected to: mongodb://localhost/
exported 232 records
```

**Unterschiede beim Dateivergleich:**

1. **Automatisch generierte `_id`-Felder:** MongoDB hat beim Import für jedes Dokument einen eindeutigen Primärschlüssel (`_id`) als 12-Byte `ObjectId` erzeugt (im Extended-JSON-Format `{"_id":{"$oid":"..."}}`), der beim Export mitgeschrieben wurde.
2. **Feldreihenfolge & Komprimierung:** Das Feld `_id` steht neu an erster Stelle jedes JSON-Objekts, und Leerzeichen nach Doppelpunkten und Kommas wurden entfernt (kompaktes JSON).

#### 3. Erneuter Import von `world_data.json` in `world_data.data`

```bash
docker compose exec mongodb mongoimport -u root -p password --authenticationDatabase admin --db world_data --collection data --file /tmp/world_data.json
```

**Konsolenausgabe & Begründung:**

```text
connected to: mongodb://localhost/
232 document(s) imported successfully. 0 document(s) failed to import.
```

Es treten keine Fehler auf; alle 232 Dokumente werden ein zweites Mal eingefügt (neu **464 Dokumente** in `data`). Da `world_data.json` keine `_id`-Werte vorgibt, generiert MongoDB für jedes Dokument eine neue `ObjectId`. Ohne zusätzlichen Unique-Index auf einem fachlichen Attribut (wie `country_code`) werden Duplikate nicht abgewiesen.

#### 4. Zweimaliger Import von `world_export.json` in `world_data.data2`

```bash
docker compose exec mongodb mongoimport -u root -p password --authenticationDatabase admin --db world_data --collection data2 --file /tmp/world_export.json
```

**Konsolenausgabe (1. Durchlauf):**

```text
connected to: mongodb://localhost/
232 document(s) imported successfully. 0 document(s) failed to import.
```

**Konsolenausgabe (2. Durchlauf):**

```text
connected to: mongodb://localhost/
continuing through error: E11000 duplicate key error collection: world_data.data2 index: _id_ dup key: { _id: ObjectId('6b1800b51220a3dd7b1dae78') }
...
0 document(s) imported successfully. 232 document(s) failed to import.
```

**Ergebnis & Begründung:**

- **1. Durchlauf:** Die Collection `data2` ist leer, weshalb alle 232 Dokumente mitsamt ihren bestehenden `_id`-Feldern importiert werden.
- **2. Durchlauf:** Alle 232 Dokumente scheitern an einem `E11000 duplicate key error`. Da `world_export.json` bereits die `_id`-Werte enthält und auf `_id` standardmässig einen **Unique Index** (`_id_`) erzwingt, werden doppelte Primärschlüssel abgelehnt.

### 03 Verwendete Commands & Erklärung

| Befehl / Parameter                               | Funktion / Zweck                                                                                             |
| ------------------------------------------------ | ------------------------------------------------------------------------------------------------------------ |
| `docker cp <quelle> <ziel>`                      | Kopiert Dateien zwischen dem Host-System und dem laufenden Docker-Container (`m165_mongo`).                  |
| `mongoimport --db <db> --collection <col>`       | Importiert Datensätze aus einer Datei in die angegebene Datenbank und Collection (legt beide bei Bedarf an). |
| `mongoexport --db <db> --collection <col> --out` | Exportiert alle Dokumente einer Collection in eine lokale Zieldatei im Extended-JSON-Format.                 |
| `--authenticationDatabase admin`                 | Gibt an, gegen welche Datenbank die Root-Zugangsdaten authentifiziert werden.                                |

### 04 Wissens-Check & Kontrollfragen

1. **Beim `mongoimport` müssen die Ziel-Datenbank und die Collection als Parameter angegeben werden.**
   - **Richtig.** In der Praxis werden Ziel-Datenbank (`--db`) und Ziel-Collection (`--collection`) explizit gesetzt (ohne Angabe nutzt `mongoimport` als Fallback die Datenbank `test` und den Dateinamen als Collection-Namen).
2. **Beim `mongoimport` müssen die Ziel-Datenbank und die Collection bereits existieren.**
   - **Falsch.** Existieren Datenbank oder Collection noch nicht, legt MongoDB beide beim Import implizit an.
3. **Beim `mongoimport` werden Indexe erstellt.**
   - **Richtig.** Wird eine neue Collection durch den Import angelegt, erstellt MongoDB automatisch den Standard-Unique-Index auf dem Primärschlüssel `_id` (`_id_`).
4. **Beim `mongoimport` werden Indexe überwacht.**
   - **Richtig.** Bestehende Unique-Indexe (wie `_id_`) werden während des Imports geprüft; verletzt ein Dokument die Eindeutigkeit, wird es mit `E11000 duplicate key error` abgewiesen.

### 05 Erwartete Lernergebnisse (165-4A)

- **Datenimport und -export in MongoDB durchführen:** Dateien im JSON-/NDJSON-Format mithilfe der MongoDB Database Tools (`mongoimport` und `mongoexport`) in eine containerisierte MongoDB-Instanz einspielen und wieder extrahieren können.
- **Verhalten von Primärschlüsseln (`_id`) und Unique-Indizes verstehen:** Erklären können, wie MongoDB beim Import fehlende `_id`-Felder als `ObjectId` ergänzt, wie sich dies beim Re-Import auf Duplikate auswirkt und warum bereits vorhandene `_id`-Werte bei einem zweiten Import zu einem `E11000 duplicate key error` führen.

## 165-4B SideQuest: Abfragen, Projektionen & Sortierung (`find`)

### 01 Einführung & Grundlagen

Für lesende Abfragen stellt MongoDB die Methode `db.<collection>.find(query, projection)` bereit. Sie gibt einen **Cursor** auf alle passenden Dokumente zurück, der sich über verkettete Methoden wie `.count()`, `.sort()` und `.limit()` weiterverarbeiten lässt.

#### Aufbau von `find()` & wichtige Abfrageoperatoren

| Element / Operator                  | Funktionsweise                                                                                              | Beispiel                               |
| ----------------------------------- | ----------------------------------------------------------------------------------------------------------- | -------------------------------------- |
| **`query` (1. Parameter)**          | Filterobjekt zur Auswahl der Dokumente (`{}` selektiert alle Dokumente einer Collection).                   | `{ continent: 'Europe' }`              |
| **`projection` (2. Param.)**        | Steuert, welche Felder zurückgegeben (`1`) oder ausgeblendet (`0`) werden (`_id` ist standardmässig `1`).   | `{ _id: 0, name: 1, capital: 1 }`      |
| **`$lt` / `$lte` / `$gt` / `$gte`** | Vergleichsoperatoren für Zahlen und Datumswerte (_less than_, _greater than_, jeweils optional _or equal_). | `{ population: { $lt: 1000000 } }`     |
| **`$regex`**                        | Musterabgleich über reguläre Ausdrücke (`^` = Anfang, `$` = Ende).                                          | `{ name: { $regex: /^Z/ } }`           |
| **`$or` / `$in`**                   | Logische ODER-Verknüpfung mehrerer Bedingungen bzw. Prüfung auf Zugehörigkeit zu einer Werteliste.          | `{ name: { $in: ['Hans', 'Heiri'] } }` |
| **`.sort({ feld: 1/-1 })`**         | Sortiert die Ergebnismenge aufsteigend (`1`) oder absteigend (`-1`).                                        | `.sort({ population: -1 })`            |
| **`.limit(n)` / `.count()`**        | Begrenzt die Ausgabe auf `n` Dokumente bzw. zählt die Anzahl gefundener Dokumente.                          | `.limit(5)` / `.count()`               |

### 02 Umsetzung der Abfragen (`world_data.data`)

Die bestehende `docker-compose.yml` und der Datenbestand aus SideQuest 4A (`use world_data`, Collection `data` mit den Feldern `_id`, `area`, `name`, `cities`, `capital`, `continent`, `population`, `country_code`) bilden die Ausgangslage:

#### 1. Datenabfragen und Projektionen

```javascript
// 1. Alle Daten der Länder aus dem Kontinent North America
db.data.find({ continent: 'North America' });

// 2. Name, Kontinent und Einwohnerzahl aller Länder aus Europa mit weniger als 1 Mio. Einwohner
db.data.find({ continent: 'Europe', population: { $lt: 1000000 } }, { _id: 0, name: 1, continent: 1, population: 1 });

// 3. Namen und Hauptstädte aller Länder, die mit 'Z' beginnen
db.data.find({ name: { $regex: /^Z/ } }, { _id: 0, name: 1, capital: 1 });

// 4. Namen und Hauptstädte aller Länder, deren Hauptstadt die Zeichenfolge 'lin' enthält
db.data.find({ capital: { $regex: /lin/ } }, { _id: 0, name: 1, capital: 1 });
```

#### 2. Dokumente zählen (`count()`)

```javascript
// 1. Anzahl der Länder aus dem Kontinent North America
db.data.find({ continent: 'North America' }).count();

// 2. Anzahl der Länder mit weniger als 1 Mio. Einwohner
db.data.find({ population: { $lt: 1000000 } }).count();
```

#### 3. Sortieren und Limitieren (`sort()`, `limit()`)

```javascript
// 1. Namen der 5 Länder mit der höchsten Einwohnerzahl
db.data.find({}, { _id: 0, name: 1 }).sort({ population: -1 }).limit(5);

// 2. Namen der 5 bevölkerungsreichsten Länder Europas
db.data.find({ continent: 'Europe' }, { _id: 0, name: 1 }).sort({ population: -1 }).limit(5);
```

### 03 Wissens-Check & Kontrollfragen

1. **Welcher MongoDB-Befehl dient zur Anzeige von Daten?**
   - `db.<collection>.find()` (oder `db.<collection>.findOne()` für ein einzelnes Dokument).
2. **Welche Parameter gehören zum `find()`-Befehl?**
   - `query`: Filterkriterien als JSON-Objekt (`{}` selektiert alle Dokumente).
   - `projection`: Auswahl der anzuzeigenden (`1`) oder auszublendenden (`0`) Attribute als JSON-Objekt.
3. **Alle Dokumente mit dem Wert `Hans` im `name`-Attribut finden:**
   ```javascript
   db.collection.find({ name: 'Hans' });
   ```
4. **Alle Dokumente mit dem Wert `Hans` oder `Heiri` im `name`-Attribut finden:**
   ```javascript
   db.collection.find({ $or: [{ name: 'Hans' }, { name: 'Heiri' }] });
   // Alternative mit $in:
   db.collection.find({ name: { $in: ['Hans', 'Heiri'] } });
   ```
5. **Alle Dokumente finden, deren `entry_date` zwischen 2000 und 2010 liegt:**
   ```javascript
   db.collection.find({
     entry_date: {
       $gte: new Date('2000-01-01'),
       $lte: new Date('2010-12-31'),
     },
   });
   ```
6. **Alle Dokumente nach `entry_date` absteigend sortieren und nur die ersten 10 ausgeben:**
   ```javascript
   db.collection.find().sort({ entry_date: -1 }).limit(10);
   ```

### 04 Erwartete Lernergebnisse (165-4B)

- **Komplexe Leseabfragen mit `find()` formulieren:** Dokumente gezielt über Vergleichsoperatoren (`$lt`, `$gte`, `$lte`), logische Operatoren (`$or`, `$in`) und reguläre Ausdrücke (`$regex`) filtern können.
- **Ergebnismengen einschränken, projizieren und sortieren:** Mithilfe von Projektionen (`1`/`0` inkl. Ausblenden von `_id`) nur benötigte Felder abrufen sowie Cursor-Methoden wie `.count()`, `.sort()` und `.limit()` kombinieren können.

## 165-4C SideQuest: Aggregation Pipeline (`aggregate`)

### 01 Einführung & Grundlagen

Die **MongoDB Aggregation Pipeline** verarbeitet Dokumente mehrstufig in einer Abfolge von Verarbeitungsschritten (**Stages**)[cite: 1]. Jede Stage nimmt die Ausgabedokumente der vorherigen Stage entgegen, transformiert, filtert oder gruppiert sie und gibt das Ergebnis an die nächste Stage weiter (vergleichbar mit `GROUP BY`, `HAVING` und Aggregatfunktionen in SQL)[cite: 1].

#### Wichtige Pipeline-Stages & Operatoren

| Stage / Operator                    | Funktionsweise                                                                                                                              | Beispiel                                                |
| ----------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------- |
| **`$match`**                        | Filtert Dokumente anhand von Suchkriterien (analog zu `find()`). Sollte möglichst früh in der Pipeline stehen, um Datenmenge zu reduzieren. | `{ $match: { continent: 'Europe' } }`                   |
| **`$group`**                        | Gruppiert Dokumente nach einem Schlüssel (`_id`) und berechnet Aggregatwerte (`$sum`, `$avg`, `$min`, `$max`).                              | `{ $group: { _id: '$continent', count: { $sum: 1 } } }` |
| **`$unwind`**                       | Zerlegt ein Array-Feld so, dass für jedes Array-Element ein eigenständiges Dokument erzeugt wird.                                           | `{ $unwind: '$basket' }`                                |
| **`$sort` / `$limit` / `$count`**   | Sortiert das Zwischenergebnis (`1` / `-1`), begrenzt die Anzahl Dokumente oder zählt sie direkt.                                            | `{ $sort: { population: -1 } }`, `{ $limit: 2 }`        |
| **Dot-Notation (`"$obj.feld"`)**    | Ermöglicht den direkten Zugriff auf Attribute innerhalb eingebetteter Subdokumente.                                                         | `'$product.price'`, `'$basket.quantity'`                |
| **`$multiply` / `$year` / `$trim`** | Berechnet Produkte zweier Zahlen, extrahiert das Jahr aus einem `ISODate` oder entfernt führende/abschliessende Leerzeichen.                | `{ $multiply: ['$product.price', '$quantity'] }`        |

### 02 Datenimport in `sq4c` (`mongoimport` via Docker)

Die drei NDJSON-Dateien (`world_data.json`, `sales.json`, `sales_array.json`) werden in den Container `m165_mongo` kopiert und ohne `--jsonArray` in die Datenbank `sq4c` importiert (unter Git Bash / MSYS2 verhindert `//tmp/...` die automatische Windows-Pfadkonvertierung):

```bash
# Dateien in den laufenden Container kopieren
docker cp ./json/SQ4C m165_mongo:/tmp/SQ4C

# Import der drei Collections (NDJSON-Format)
docker exec m165_mongo mongoimport --username root --password password --authenticationDatabase admin --db sq4c --collection world_data --file //tmp/SQ4C/world_data.json
docker exec m165_mongo mongoimport --username root --password password --authenticationDatabase admin --db sq4c --collection sales --file //tmp/SQ4C/sales.json
docker exec m165_mongo mongoimport --username root --password password --authenticationDatabase admin --db sq4c --collection sales_array --file //tmp/SQ4C/sales_array.json

# In die MongoDB-Shell wechseln und Datenbank auswählen
docker exec -it m165_mongo mongosh -u root -p password --authenticationDatabase admin
```

```javascript
use sq4c
```

### 03 Umsetzung der Abfragen

#### Teil 1: `world_data` (232 Dokumente)

```javascript
// 1. Wie viele Länder gibt es in Europa? (Ergebnis: 46)
db.world_data.aggregate([{ $match: { continent: 'Europe' } }, { $count: 'countries_in_europe' }]);

// 2. Wie viele Länder gibt es in jedem Kontinent?
db.world_data.aggregate([{ $group: { _id: '$continent', countries: { $sum: 1 } } }, { $sort: { countries: -1 } }]);

// 3. Wie viele Länder und wie viele Einwohner haben die verschiedenen Kontinente?
db.world_data.aggregate([
  {
    $group: {
      _id: '$continent',
      countries: { $sum: 1 },
      population: { $sum: '$population' },
    },
  },
  { $sort: { population: -1 } },
]);

// 4. Zeige nur die zwei Kontinente mit den meisten Einwohnern an (Asia & Africa)
db.world_data.aggregate([{ $group: { _id: '$continent', population: { $sum: '$population' } } }, { $sort: { population: -1 } }, { $limit: 2 }]);
```

#### Teil 2: `sales` (1'000 Dokumente mit eingebettetem `product`-Objekt)

```javascript
// 1. Welche Kunden haben am häufigsten eingekauft? (Top: Ernie Stenseth mit 33)
db.sales.aggregate([{ $group: { _id: '$name', anzahl_einkaeufe: { $sum: 1 } } }, { $sort: { anzahl_einkaeufe: -1 } }]);

// 2. Welche Kunden haben den höchsten Umsatz generiert? (Top: Tonette Wenner mit 352.7)
db.sales.aggregate([
  {
    $group: {
      _id: '$name',
      umsatz: { $sum: { $multiply: ['$product.price', '$quantity'] } },
    },
  },
  { $sort: { umsatz: -1 } },
]);

// 3. In welchem Jahr wurde der höchste Umsatz erzielt? (2015 mit 999.5)
db.sales.aggregate([
  {
    $group: {
      _id: { $year: '$when' },
      umsatz: { $sum: { $multiply: ['$product.price', '$quantity'] } },
    },
  },
  { $sort: { umsatz: -1 } },
  { $limit: 1 },
]);

// 4. Welche drei Produkte wurden am häufigsten verkauft? (Yoghurt 500gr, Mohnkuchen, Parmesan)
db.sales.aggregate([
  {
    $group: {
      _id: '$product.name',
      verkaufte_menge: { $sum: '$quantity' },
    },
  },
  { $sort: { verkaufte_menge: -1 } },
  { $limit: 3 },
]);
```

#### Teil 3: `sales_array` (1'000 Dokumente mit `basket`-Array)

```javascript
// 1. Wie oft wurde welches Produkt gekauft? (Top: Honig mit 250)
db.sales_array.aggregate([
  { $unwind: '$basket' },
  {
    $group: {
      _id: { $trim: { input: '$basket.product' } },
      anzahl_verkauft: { $sum: '$basket.quantity' },
    },
  },
  { $sort: { anzahl_verkauft: -1 } },
]);

// 2. Wie oft wurden Produkte gekauft, die das Wort "Käse" enthalten?
db.sales_array.aggregate([
  { $unwind: '$basket' },
  { $match: { 'basket.product': /Käse/i } },
  {
    $group: {
      _id: { $trim: { input: '$basket.product' } },
      anzahl_verkauft: { $sum: '$basket.quantity' },
    },
  },
]);

// 3. Wie hoch ist der Umsatz der drei "besten" Kunden? (Bette Nicka, Gladys Rim, Youlanda Schemmer)
db.sales_array.aggregate([
  { $unwind: '$basket' },
  {
    $group: {
      _id: '$name',
      gesamtumsatz: {
        $sum: { $multiply: ['$basket.price', '$basket.quantity'] },
      },
    },
  },
  { $sort: { gesamtumsatz: -1 } },
  { $limit: 3 },
]);
```

### 04 Wissens-Check & Kontrollfragen

1. **Wie zählt man alle Dokumente mit gleichen Werten für das Attribut `country` in einer Collection namens `sales`?**

```javascript
db.sales.aggregate([{ $group: { _id: '$country', count: { $sum: 1 } } }]);
```

2. **Wie zählt man alle Dokumente mit gleichen Werten für das Attribut `country` in `sales`, aber nur wenn das Verkaufsjahr grösser oder gleich 2022 ist?**

```javascript
db.sales.aggregate([{ $match: { year: { $gte: 2022 } } }, { $group: { _id: '$country', count: { $sum: 1 } } }]);
```

3. **Wie kann man auf die Elemente von verschachtelten Arrays zugreifen?**

- Mit der Stage **`$unwind`** (z.B. `{ $unwind: '$basket' }`). Sie zerlegt das Array und erzeugt für jedes enthaltene Element ein eigenes Dokument, sodass anschliessend über Dot-Notation (`'$basket.product'`, `'$basket.quantity'`) gruppiert, gefiltert und gerechnet werden kann.

### 05 Erwartete Lernergebnisse (165-4C)

- **Mehrstufige Datenanalysen mit `aggregate()` aufbauen:** Pipeline-Stages wie `$match`, `$group`, `$sort`, `$limit` und `$count` sinnvoll kombinieren sowie Berechnungen über eingebettete Felder (`$multiply`, `$sum`, Dot-Notation) durchführen können.
- **Verschachtelte Arrays in Aggregationen auswerten:** Mithilfe von `$unwind` Array-Strukturen auflösen und einzelne Array-Einträge über mehrere Dokumente hinweg aggregieren können.
