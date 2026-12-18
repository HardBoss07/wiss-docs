# Quiz-App (Modul 294)

Eine interaktive React-Quiz-Applikation zum Spielen und Verwalten von Quizfragen, deren Fragen aus einer lokalen JSON-Datenbank (`db.json`) geladen werden.

## Starten

Für den Betrieb werden zwei lokale Server benötigt:

1. **Abhängigkeiten installieren:**

```bash
npm install
```

Installiert alle benötigten Pakete (React, React Router, Vite, ESLint, Vitest und `json-server`).

2. **REST-API starten (Terminal 1):**

```bash
npm run api
```

Startet `json-server` mit `db.json` unter `http://localhost:3000`. 3. **Frontend starten (Terminal 2):**

```bash
npm run dev
```

Startet den Vite-Entwicklungsserver unter `http://localhost:5173`.

## Prüfen

- **Tests ausführen:**

```bash
npm test
```

Führt alle automatisierten Unit-Tests mit Vitest aus.

- **Code-Qualität prüfen:**

```bash
npm run lint
```

Prüft den Quellcode mit ESLint auf Syntax- und Regelverstösse.
