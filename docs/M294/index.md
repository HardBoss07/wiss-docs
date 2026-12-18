# Modul 294 - Frontend einer interaktiven Webapplikation realisieren

[Source Code Dateien hier](../../projects/M294/)

[Projekt GitHub Repo hier](https://github.com/HardBoss07/m294-projektarbeit)

## 294-1A SideQuest:

- **Bestellte Pakete (`package.json`):** 2 `dependencies` (`react`, `react-dom`) und 9 `devDependencies` (Vite, ESLint & Plugins) - insgesamt 11 ausdrücklich verlangte Pakete.
- **Gelieferte Pakete (`node_modules` / `package-lock.json`):** ~143-168 installierte Pakete (rund 80 MB) durch transitive Abhängigkeiten.
- **Sicherheitsprüfung (`npm audit`):** `5 high severity vulnerabilities` in den Paketen der Vite-Vorlage. Gemäss Vorgabe nur notiert und **nicht** mit `npm audit fix --force` behoben, um keine Breaking Changes durch unkontrollierte Versions-Upgrades zu riskieren.
- **Paket-Check auf npmjs.com (`react` vs. `picocolors`):**
- `react`: Gepflegt vom Meta React-Core-Team (viele Maintainer), > 25 Mio. Downloads/Woche, regelmässige Releases.
- `picocolors`: Gepflegt von einem einzelnen Maintainer (Alexey Raspopov), > 50 Mio. Downloads/Woche (Basis-Abhängigkeit fast aller CLI-Tools), sehr seltene Updates.

## 294-1B SideQuest:

### Lernziele & Erkenntnisse

- **`const`, `let`, Pfeilfunktionen, Objekte & Listen:** Moderne JS-Grundlagen statt klassischer Java-Klassen verwendet (`const` für unveränderliche Referenzen, `{}` für Datenobjekte, `[]` für Arrays und `(param) => ...` als kompakte Funktionssyntax).
- **`export` & `import`:** Quizdaten ausgelagert in eine eigene Datei (`questions.js`) und gezielt in `App.jsx` importiert.
- **Werte in JSX (`{}`):** Dynamische Inhalte (wie Fragetext, Kategorie und `questions.length`) über geschweifte Klammern direkt im Markup ausgegeben.
- **Listen rendern mit `map`:** Aus dem `answers`-Array dynamisch `<button>`-Elemente erzeugt - inklusive eindeutigem `key`-Prop, damit React die Elemente sauber auseinanderhalten kann.

## 294-2A SideQuest:

- **Vier Fehler im Footer gefunden & behoben:**
  - **Terminal (Build-Fehler):** Nicht geschlossenes `<span class="spacer">` (`Expected corresponding JSX closing tag`) -> durch `</span>` geschlossen.
  - **Browserkonsole (Warnung):** `class` statt `className` (`Invalid DOM property`) -> an allen drei Stellen auf `className` geändert.
  - **Bildschirm (falsche Ausgabe):** Kommentar `// ...` ohne `{/* ... */}` und `questions.length` ohne `{}` wurden als reiner Text gerendert.
- **Komponenten-Struktur (`src/components/`):** UI in `AppHeader.jsx`, `QuestionCard.jsx` und `AppFooter.jsx` ausgelagert. `App.jsx` enthält nur noch Imports und die drei Komponenten-Tags.
- **Experiment Kleinschreibung (`<questionCard />`):** Klein geschriebene Tags interpretiert React als normale HTML-Tags statt als Komponenten - die Karte verschwindet und die Konsole meldet einen unbekannten Tag (`is unrecognized in this browser`).

## 294-2B SideQuest:

- **Warum `useState` statt `let`:** Eine normale `let`-Variable ändert zwar ihren Wert im Speicher, löst aber kein Re-Rendering der Komponente aus. Erst `const [selected, setSelected] = useState(null)` informiert React über die Änderung und zeichnet die UI neu.
- **Event-Handler:** `onClick={() => setSelected(answer)}` übergibt eine Pfeilfunktion, damit der State erst beim Klick und nicht schon beim Rendern gesetzt wird.
- **Abgeleitete Werte & Feedback:** `isAnswered` und `isCorrect` werden direkt aus `selected` berechnet (kein redundanter State). `classFor(answer)` färbt die gewählte/richtige Antwort (`correct`/`wrong`), `disabled={isAnswered}` sperrt weitere Klicks und `&&` blendet das Ergebnis-Banner ein.
- **Denkfrage B4 (Warum `AppHeader` den State nicht kennt):** Der State `selected` liegt lokal in `QuestionCard`. Geschwisterkomponenten wie `AppHeader` haben keinen Zugriff darauf - dafür muss der State später in die gemeinsame Elternkomponente (`App`) hochgezogen werden (Lifting State Up).

## 294-3A SideQuest:

- **Was sind Props:** Props (Properties) sind Eingabeparameter, mit denen eine Elternkomponente Daten von aussen nach unten in eine Kindkomponente übergibt (`<QuestionCard question={questions[0]} />`). So lässt sich dieselbe Komponente mehrfach mit unterschiedlichen Daten darstellen, während der `useState` pro Komponenten-Instanz getrennt bleibt.
- **Übergabe & Entgegennahme (`Component(props)` vs. `Component({ title, count })`):**
  - `function Component(props)`: Nimmt das gesamte Props-Objekt entgegen; der Zugriff erfolgt über `props.title` und `props.count`.
  - `function Component({ title, count })`: Entpackt die Eigenschaften direkt per Object Destructuring in der Parameterliste. Vergisst man die geschweiften Klammern (`function Component(title, count)`), landet das gesamte Props-Objekt im ersten Parameter und der zweite ist `undefined`.
- **Text vs. Zahl (`"3"` vs. `{3}`):** Anführungszeichen übergeben immer einen String (`total="3"` -> `"3" + 1` ergibt `"31"`), geschweifte Klammern übergeben JavaScript-Ausdrücke und Zahlen (`total={3}` bzw. `total={questions.length}` -> `3 + 1` ergibt `4`).
- **Props sind nur zum Lesen (Immutability):** Direkte Änderungen an Props (z.B. `question.text = "Geändert"`) lösen eine ESLint-Warnung aus und verändern ungewollt die Daten der Elternkomponente.
- **Erweiterung Kategoriefarben (`badgeColors`):** Über ein Mapping-Objekt (`badgeColors[category] || "badge-accent"`) und Backticks werden den Kategorien dynamische CSS-Klassen zugewiesen, inklusive Fallback-Farbe für unbekannte Kategorien.

## 294-3B SideQuest:

- **Listen rendern & stabile `key`-Props:** Mit `questions.map(...)` wird aus dem Daten-Array eine Liste von `QuestionCard`-Komponenten erzeugt. Ein stabiler `key={question.id}` verknüpft den lokalen `useState` der Karte fest mit der Frage - bei `key={index}` bliebe der State beim Umsortieren (`toReversed()`) an der Listenposition hängen und wandert zu einer falschen Frage.
- **Callbacks & State hochziehen (Lifting State Up):**
  - **Datenfluss:** Props fliessen nach unten (`question`, `score`, `total`), Meldungen fliessen über Callback-Funktionen nach oben (`onAnswer={handleAnswer}`).
  - **Übergabe ohne Klammern:** `onAnswer={handleAnswer}` übergibt die Funktionsreferenz; `onAnswer={handleAnswer()}` würde die Funktion sofort beim Rendern ausführen und eine Endlosschleife (`Too many re-renders`) auslösen.
  - **Gemeinsamer Elternteil:** Da `QuestionCard` das Ergebnis ermittelt, aber `AppHeader` (und `QuizProgress`) den Stand anzeigt, liegt der State (`score`, `answered`) in `App`.
- **Immutability bei Arrays in `useState`:** Bestehende Arrays dürfen nie mit `log.push(...)` mutiert werden, da die Referenz gleich bleibt und React kein Re-Rendering auslöst. Stattdessen wird mit dem Spread-Operator ein neues Array erzeugt (`setLog([...log, neu])`).
- **Rendering-Verhalten im Entwicklungsmodus:** `<StrictMode>` ruft Komponentenfunktionen beim Zeichnen zur Kontrolle zweimal auf, Event-Handler (`handleAnswer`) laufen jedoch nur exakt einmal pro Klick. Ändert sich ein State nicht (z.B. falsche Antwort ohne Punkteänderung), zeichnet React die Elternkomponente gar nicht neu.
- **Falle bei bedingtem Rendern (`0 && ...`):** In JSX rendert React die Zahl `0` direkt auf dem Bildschirm, wenn eine `&&`-Bedingung mit `0` startet - daher immer explizit vergleichen (`errors > 0 && ...`).

## 294-4A SideQuest:

- **Sequenzieller Ablauf mit Index-State:** Statt alle Karten per `map` anzuzeigen, verwaltet `App` einen `index`-State (`useState(0)`) und reicht jeweils `questions[index]` sowie `number={index + 1}` und `total={questions.length}` als Props an eine einzige `QuestionCard` weiter.
- **Komponenten-Reset via `key`:** Steht dieselbe `QuestionCard` bei der nächsten Frage an derselben Position, behält sie ohne `key` ihren internen State (`selected`, `showHint`). Mit `key={question.id}` erkennt React bei neuer Frage einen neuen Schlüssel, verwirft die alte Instanz samt State und erzeugt eine frische Karte.
- **Abgeleitete Werte statt redundantem State:** `const isFinished = index === questions.length;` (und in `QuizResult` `total - score`) wird bei jedem Rendern direkt aus bestehenden States berechnet. Ein eigener `useState` wäre hier fehleranfällig, da man ihn bei jeder Index-Änderung manuell synchron halten müsste.
- **Bedingtes Rendern mit Ternary-Operator (`? :`) & Callback-Reset:** Ist `isFinished` wahr, rendert `QuizResult` die Auswertung; über den Callback `onRestart={handleRestart}` setzt `App` alle States (`index`, `score`, `answered`) wieder auf `0`.
- **Erweiterung Button-Text:** Über die Props `number` und `total` entscheidet `QuestionCard` selbstständig, ob der Weiter-Button `"Weiter"` oder auf der letzten Frage `"Zum Resultat"` anzeigt.

## 294-4B SideQuest:

- **Client-Side Routing mit `react-router` (v8):** `<BrowserRouter>` in `main.jsx` umschliesst die App, `<Routes>` und `<Route>` in `App.jsx` ordnen URL-Pfade (`/` -> `StartPage`, `/quiz` -> `QuizPage`, `/questions` -> `QuestionsPage`, `*` -> `NotFoundPage`) den jeweiligen Seitenkomponenten zu.
- **Gemeinsames Layout mit `<Outlet />`:** `Layout.jsx` kapselt `AppHeader`, `<main><Outlet /></main>` und `AppFooter` als übergeordnete Layout-Route, sodass der Seitenrahmen auf allen Unterseiten (inklusive 404) erhalten bleibt.
- **Navigation ohne Page-Reload (`<Link>` & `<NavLink>`):** `<Link to="/quiz">` wechselt die Ansicht clientseitig ohne Browser-Neuladen. `<NavLink>` setzt zusätzlich automatisch die CSS-Klasse `active` auf den Link der aktuell geöffneten Route.
- **Komponenten-Lebenszyklus beim Seitenwechsel & `useLocation`:** Verlässt man `/quiz` über die Navigation, wird `QuizPage` komplett aus dem DOM entfernt (_unmounted_) und verliert ihren lokalen Spiel-State. In `NotFoundPage` liest `useLocation()` über `location.pathname` die nicht gefundene URL aus.

## 294-5A SideQuest:

- **Mock-REST-API mit `json-server`:** Als `devDependency` installiert und über `"api": "json-server db.json"` gestartet. Stellt Daten aus `db.json` über HTTP-Endpunkte (z.B. `/questions` auf Port 3000) bereit und lädt Änderungen bei jedem Speichern automatisch neu.
- **Asynchrones Laden mit `fetch`, `async/await` & `useEffect`:**
  - `fetch()` gibt ein `Promise` zurück; erst mit `await fetch(...)` und `await response.json()` erhält man die aufgelösten JSON-Daten.
  - `useEffect(() => { ... }, [])` führt den Ladevorgang genau einmal beim Mounten der Komponente aus. Fehlt das Dependency-Array `[]`, entsteht durch `setQuestions` eine Endlosschleife aus Re-Renderings und Serveranfragen.
- **Saubere Fehler- und Ladezustände (`isLoading`, `error`, `response.ok`):**
  - `fetch` wirft nur bei echten Netzwerkfehlern (z.B. Server aus -> `Failed to fetch`) eine Exception. HTTP-Fehler wie `404` müssen explizit über `if (!response.ok) throw new Error(...)` abgefangen werden.
  - `setIsLoading(false)` steht nach `try/catch`, damit die Ladeanzeige in jedem Fall beendet wird. Die frühen `if (isLoading)`- und `if (error)`-Returns müssen nach allen Hooks stehen (Rules of Hooks).
- **Fehlersuche in `QuestionsPage.jsx`:** Drei typische Async-Fehler behoben: falscher Endpunkt (`/question` -> `/questions` -> `Status 404`), vergessenes `await` vor `response.json()` (`questions.map is not a function`) sowie der fehlende Funktionsaufruf `loadQuestions()` innerhalb von `useEffect`.
- **XSS-Schutz durch JSX (`{}`):** HTML-Tags aus Serverdaten (z.B. `<b>jeder</b>`) werden von React in `{}` automatisch als reiner Text escaped und nie als ausführbares HTML gerendert.

## 294-5B SideQuest:

- **Kontrollierte Formularfelder (`value` & `onChange`):** Eingabefelder sind über `value={state}` und `onChange={(e) => setState(e.target.value)}` direkt an React-States gekoppelt. Fehlt `onChange`, wird das Feld schreibgeschützt (_read-only field_). Bei Listen wie den vier Antworten erzeugt `answers.with(index, e.target.value)` ein neues Array ohne direkte Mutation.
- **Formular-Validierung & `e.preventDefault()`:**
  - `e.preventDefault()` in `handleSubmit` verhindert das standardmässige Neuladen der Seite durch den Browser.
  - Ein `errors`-Objekt im `useState` speichert pro Feld eine eigene Fehlermeldung und steuert sowohl die CSS-Klasse (`"field invalid"`) als auch die Meldungstexte unter den Feldern.
  - Sind alle Eingaben gültig (inklusive Prüfung über `answers.includes(correct)`, ob die richtige Antwort exakt einer der vier Antworten entspricht), werden die Daten per `onSave(...)` an die Elternkomponente gemeldet.
- **Daten senden mit `POST` & Programmatische Navigation (`useNavigate`):**
  - `fetch` sendet den neuen Eintrag mit `method: "POST"`, `headers: { "Content-Type": "application/json" }` und `body: JSON.stringify(question)` an `json-server`.
  - Nach erfolgreichem Speichern wechselt `navigate("/questions")` (mit führendem `/` für einen absoluten Pfad) direkt zur Fragenliste, die daraufhin neu mountet und die aktuelle Liste vom Server lädt.
- **Einträge löschen mit `DELETE`, `window.confirm` & `filter`:**
  - Vor dem Löschen holt `window.confirm(...)` eine Bestätigung ein; erst danach wird `fetch(\`${API_URL}/questions/${id}\`, { method: "DELETE" })` ausgeführt.
  - Nach erfolgreicher Server-Antwort entfernt `setQuestions(questions.filter((q) => q.id !== id))` den Eintrag sofort ohne Neuladen aus dem UI-State.
- **Client- vs. Server-Validierung:** Validierung im Browser verbessert nur die Benutzerführung im Formular - direkte `POST`-Anfragen über Konsole oder API-Tools umgehen das Formular, weshalb ein echtes Backend Eingaben immer selbst prüfen muss.

## 294-6A SideQuest:

- **Dynamische Routen & `useParams()`:** Mit `path="/questions/:id/edit"` und `useParams()` wird die ID aus der URL (immer als String) ausgelesen, um gezielt einen einzelnen Datensatz vom Server (`${API_URL}/questions/${id}`) zu laden. Der Effekt benötigt `[id]` im Dependency-Array (sonst ESLint-Warnung `missing dependency: 'id'`), damit bei einem ID-Wechsel neu geladen wird.
- **Formular-Initialisierung & Ladezustand (`isLoading`):** `QuestionForm` übernimmt die Anfangswerte einmalig beim ersten Mounten in seinen `useState`. Wird das Formular ohne `if (isLoading)` zu früh gerendert, stürzt die App ab (`Cannot read properties of null`) oder das Formular bleibt mit leeren Startwerten stehen, obwohl die Daten danach vom Server ankommen (Optionale Übung 2).
- **Einträge aktualisieren mit `PUT`:** `handleSave` sendet den geänderten Datensatz mit `method: "PUT"` an `/questions/${id}` und leitet danach per `navigate("/questions")` zurück. Bei Speicherfehlern wird `window.alert(...)` genutzt, damit ein Fehler-Banner nicht das ausgefüllte Formular überschreibt.
- **Authentifizierungs-State & Geschützte Routen (`RequireLogin`):**
  - `isLoggedIn` liegt als State in `App` (wird beim Neuladen der Seite wieder auf `false` zurückgesetzt) und steuert über bedingtes Rendern (`{isLoggedIn && <>...</>}`), ob Bearbeiten-, Löschen- und Erstellen-Buttons angezeigt werden.
  - **Drei Fehler in `RequireLogin.jsx` behoben:** Prop-Name an `App.jsx` angepasst (`isLoggedIn` statt `loggedIn`), Bedingung negiert (`if (!isLoggedIn)`) sowie `<Outlet />` als JSX-Element statt der Funktionsreferenz `Outlet` zurückgegeben (`Functions are not valid as a React child`). `<Navigate to="/login" replace />` ersetzt den Verlaufseintrag, damit der Zurück-Button im Browser keine Endlosschleife erzeugt.
- **Sicherheit im Frontend vs. Backend (Optionale Übung 1):** Clientseitiges Login, ausgeblendete Buttons und im Browser einsehbare Zugangsdaten (`localhost:5173/src/pages/LoginPage.jsx`) schützen nur die Oberfläche. Direkte `DELETE`- oder `PUT`-Requests über die Browserkonsole an `json-server` werden trotzdem ausgeführt - echte Zugriffskontrolle erfordert einen geschützten Server.

## 294-6B SideQuest:

- **Logik auslagern & Unit-Tests mit Vitest:** Validierungsregeln (`validateFilm`, `validateQuestion`) als reine Funktionen in eigene Dateien ausgelagert, damit sie unabhängig vom UI-Rendering getestet werden können. Tests prüfen sowohl gültige als auch ungültige Eingaben (`describe`, `it`, `expect(...).toBe(...)`).
- **Objektvergleich in Tests (`toBe` vs. `toStrictEqual`):** `toBe` prüft Referenzgleichheit (`===`) und schlägt bei zwei inhaltlich identischen Objekten fehl; `toStrictEqual` vergleicht alle Felder rekursiv auf Gleichheit (Erweiterung Übung 2).
- **Debugging mit Haltepunkten & React Developer Tools:**
  - `debugger;` stoppt die Ausführung bei offenen Entwicklertools; unter _Scope_ sind lokale Variablen (`film`, `isCorrect`) und Closure-States (`score`) einsehbar, unter _Call Stack_ der Aufrufweg vom Formular über `onSave` in die Elternkomponente.
  - **Asynchrone State-Updates (Optionale Übung 1):** Nach `setScore(score + 1)` behält `score` im laufenden Handler noch seinen alten Wert (`0`), da React State-Änderungen erst für die nächste Aktualisierung vormerkt.
  - Der Tab _Components_ der React Developer Tools zeigt die aktuellen Hooks (`useState`, `useEffect`) und Props jeder Komponente live an.
- **Drei Fehler in `EditQuestionPage.jsx` behoben:**
  - **ESLint (`react-hooks/exhaustive-deps` & `no-debugger`):** Fehlendes `id` im Dependency-Array von `useEffect` (`[id]`) ergänzt und vergessenes `debugger;` entfernt.
  - **Browser-Tab _Network_:** Falsche HTTP-Methode (`POST` statt `PUT`) und fehlende ID im Endpunkt (`${API_URL}/questions/${id}`) korrigiert, damit bestehende Fragen aktualisiert statt als Duplikate neu angelegt werden.
- **Projektdokumentation (`README.md`):** Vite-Standardtext durch eine Start- und Prüfanleitung (`npm install`, `npm run api`, `npm run dev`, `npm test`, `npm run lint` inklusive Server-Adressen) ersetzt.
