## Musterlösung zur Selbstkontrolle

### Teil A: Lösungen Quiz-App lesen

- **A1:**

1. `src/components/QuestionCard.jsx`, **Zeile 28**: `onAnswer(answer === correct && !showHint);`. Da der Benutzer zuvor auf <<Tipp zeigen>> geklickt hat, ist `showHint` auf `true`. Damit wird `!showHint` zu `false` und `onAnswer(false)` aufgerufen (kein Punkt).
2. `src/components/QuestionCard.jsx`, **Zeile 71**: `{number === total ? 'Zum Resultat' : 'Weiter'}`. Da es die dritte und letzte Frage ist (`number === total`), lautet der Text **`Zum Resultat`**.

- **A2:**

1. `validateQuestion` in `src/validateQuestion.js` (**Zeilen 1-10**). Rückgabewert ist ein Objekt: `{ category: '', text: '', answers: 'Füll alle vier Antworten aus.', correct: 'Schreib eine der vier Antworten genau gleich ab.' }` (da `correct` vermutlich nicht mehr mit dem leeren Feld übereinstimmt; falls `correct` noch einer anderen Antwort entspricht, ist `correct: ''`).
2. In `src/components/QuestionForm.jsx`, **Zeile 60** (`{errors.answers && <span className="error">{errors.answers}</span>}`) unterhalb der vier Antwort-Inputs innerhalb des `<fieldset>`. Das betroffene `<div>` in **Zeile 51** erhält die Klasse **`field invalid`**.

- **A3:**
- `score`, `answered` und `index` sind lokale States in `QuizPage.jsx` (**Zeilen 11-13**). Beim Wechsel auf `/questions` wird `QuizPage` von React aus dem DOM entfernt (_unmounted_) und ihr lokaler State geht verloren.
- `isLoggedIn` hingegen liegt weiter oben im Komponentenbaum in `App.jsx` (**Zeile 14**). Da `App` beim Seitenwechsel gemountet bleibt, bleibt auch `isLoggedIn` erhalten.
- **A4:**
- Ein Benutzer kann die geschützten URLs (`/questions/new` oder `/questions/1/edit`) trotzdem direkt in die Adresszeile des Browsers eintippen (oder direkt `POST`/`PUT`/`DELETE`-Requests gegen `json-server` senden).
- In React übernimmt `src/components/RequireLogin.jsx` (**Zeilen 3-9**) zusammen mit der Wrapper-Route in `src/App.jsx` (**Zeilen 36-39**) den Schutz und leitet nicht eingeloggte Besucher per `<Navigate replace to="/login"/>` um.

### Teil B: Lösungen Fehlersuche

- **B1 (`QuizPage.jsx`):**

1. **Zeile 11:** `await` vor `response.json()` fehlt (`const data = await response.json();`). Ohne `await` ist `data` ein `Promise` statt eines Arrays und `questions[index]` ist `undefined`.
2. **Zeile 16:** Das Dependency-Array `[]` am Ende von `useEffect(..., [])` fehlt. Dadurch läuft `useEffect` nach jedem Render-Vorgang erneut und löst eine Endlosschleife von `fetch`-Requests aus.
3. **Zeile 26:** `onAnswer={handleAnswer()}` ruft die Funktion sofort beim Rendern auf statt die Referenz `onAnswer={handleAnswer}` zu übergeben -> Endlosschleife (`Too many re-renders`).

- **B2 (`QuestionForm.jsx`):**

1. **Zeile 5:** `e.preventDefault();` fehlt in `handleSubmit`. Beim Absenden lädt der Browser die komplette Seite neu und der React-State geht verloren.
2. **Zeile 14:** Das `<input value={text} />` hat keinen `onChange`-Handler (`onChange={(e) => setText(e.target.value)}`) und ist dadurch schreibgeschützt (_read-only_).
3. **Zeilen 20-21:** Das Array `answers` wird direkt mutiert (`answers[index] = ...`). Da die Array-Referenz gleich bleibt, erkennt React keine Änderung und rendert nicht neu. Korrekt: `setAnswers(answers.with(index, e.target.value))` (oder Kopie via `[...answers]`).

- **B3 (`EditQuestionsPage.jsx`):**

1. **Zeile 15:** `id` fehlt im Dependency-Array (`[id]`). Wechselt die ID in der URL, wird die neue Frage nicht geladen (ESLint `exhaustive-deps`).
2. **Zeilen 18-19:** Falsche HTTP-Methode `'POST'` und fehlende `/${id}` in der URL (`${API_URL}/questions/${id}` mit `method: 'PUT'`). Sonst wird eine neue Frage angelegt statt die bestehende überschrieben.
3. **Zeile 23:** Relativer Pfad `navigate('questions')` statt absolutem Pfad `navigate('/questions')` (führt auf `/questions/:id/edit/questions` -> 404).

- **B4 (`RequireLogin.jsx`):**

1. **Zeile 6:** Props werden nicht destrukturiert (`function RequireLogin({ isLoggedIn })` statt `function RequireLogin(loggedIn)`). Ohne `{}` ist `loggedIn` das gesamte Props-Objekt (immer _truthy_).
2. **Zeile 7:** Die Bedingung ist verdreht: Es muss `if (!isLoggedIn)` heissen, damit nur **nicht** eingeloggte Benutzer umgeleitet werden.
3. **Zeile 10:** `return Outlet;` gibt die Komponentenfunktion selbst zurück statt ein JSX-Element (`return <Outlet/>;`).

### Teil C: Lösungen Erweiterungen

- **C1:**

1. `const [selectedCategory, setSelectedCategory] = useState('Alle');` in `QuestionsPage.jsx` (direkt nach Zeile 8).
2. Abgeleiteter Wert beim Rendern: `const visibleQuestions = selectedCategory === 'Alle' ? questions : questions.filter((q) => q.category === selectedCategory);`
3. Das `<select>`-Element (mit `value={selectedCategory}` und `onChange={(e) => setSelectedCategory(e.target.value)}`) wird oberhalb der Liste (zwischen Zeile 58 und 59) platziert. In Zeile 60 wird dann `visibleQuestions.map(...)` statt `questions.map(...)` verwendet.

- **C2:**

1. Neuer State `const [eliminated, setEliminated] = useState([]);` in `QuestionCard.jsx` (nach Zeile 14). Beim Wechsel zur nächsten Frage wird dieser State automatisch zurückgesetzt, weil `QuizPage.jsx` in **Zeile 74** `key={question.id}` auf `<QuestionCard/>` setzt - dadurch zerstört React bei neuer ID die alte Instanz und mountet eine neue.
2. Im Button-Rendering (**Zeile 48**) wird `disabled={isAnswered || eliminated.includes(answer)}` gesetzt.

- **C3:**

1. Die Erfolgsquote ist ein **abgeleiteter Wert**, der sich bei jedem Rendern direkt aus den bereits vorhandenen Props `score` und `total` berechnen lässt (ein eigener State wäre redundant und fehleranfällig).
2. Berechnung: `const percentage = total === 0 ? 0 : Math.round((score / total) * 100);`. Eingefügt wird ein dritter `<div>`-Block innerhalb von `<div className="stats">` in `QuizResult.jsx` zwischen **Zeile 16 und 17** (`<div><b>{percentage} %</b><span>Erfolgsquote</span></div>`).

### Teil D: Lösungen eigenes Projekt (SecureMessenger)

- **D1:**

1. `src/App.jsx`. Beim Mounten lädt ein `useEffect`-Hook alle drei Endpunkte (`/users`, `/chats`, `/messages`) parallel über `Promise.all` und speichert sie in den States `users`, `chats` und `messages`.
2. `selectedChatId` (speichert die aktuell in der Seitenleiste ausgewählte Konversations-ID) und `editingMessage` (speichert die Nachricht, die gerade im Bearbeitungsmodus ist, oder `null`).

- **D2:**

1. Collections: `users`, `chats`, `messages`. Felder von `messages`: `id` (z.B. `"m1"`), `chatId` (z.B. `"c1"`), `senderId` (z.B. `"u1"`), `text` (z.B. `"Hey Bob..."`), `timestamp` (z.B. `"14:10"`).
2. `handleDeleteUser` ermittelt zuerst alle Chats, an denen der zu löschende Benutzer beteiligt ist (`participants`), löscht danach per `DELETE` alle Nachrichten innerhalb dieser Chats (sowie alle vom Benutzer verfassten Nachrichten), löscht anschliessend die betroffenen Chats selbst per `DELETE` und entfernt zum Schluss das Benutzerobjekt aus `users` per `DELETE`.

- **D3:**

1. `/` -> `MessengerPage.jsx`, `/login` -> `LoginPage.jsx`, `/chats` -> `ChatsManagePage.jsx`, `/admin` -> `AdminPage.jsx`, `*` -> `NotFoundPage.jsx`.
2. `ProtectedRoute.jsx` erhält die Prop `isAllowed` (sowie `redirectTo`). Für `/chats` wird `isAllowed={Boolean(currentUser)}` (bzw. `currentUser !== null`) übergeben, für `/admin` wird zusätzlich die Rolle geprüft (`isAllowed={currentUser?.role === 'admin'}`).

- **D4:**
- Der Gast sieht in der Seitenleiste alle Kanäle (`#c1`, `#c2`, `#c3`) sowie reale Zeitstempel (`HH:mm`), während Absendername und Nachrichtentext maskiert als Hex-Strings angezeigt werden.
- Verantwortlich dafür ist die Komponente `src/components/MessageBubble.jsx` mit der Hilfsfunktion `hashString()`.
- Beim Neuladen der Seite (`F5`) wird der flüchtige React-State `currentUser` in `App.jsx` wieder auf `null` zurückgesetzt - der Benutzer ist abgemeldet und befindet sich wieder im Gastmodus.
