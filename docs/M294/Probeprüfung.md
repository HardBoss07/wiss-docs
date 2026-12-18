## Probeprüfung Modul 294 - Frontend mit React (40 Punkte)

### Teil A: Code der Quiz-App lesen und verstehen (10 Punkte)

**Aufgabe A1 (3 Punkte):** Ein Benutzer befindet sich auf `/quiz` und beantwortet die dritte (und letzte) Frage. Zuerst klickt er auf <<Tipp zeigen>>, danach wählt er die korrekte Antwort aus und klickt anschliessend auf den Button unten rechts.

1. Nenne **Datei und Zeile**, in der berechnet wird, ob für diese Antwort ein Punkt vergeben wird. Warum gibt es in diesem Fall keinen Punkt? (1.5 Pkt.)

antwort: src/components/QuestionCard.jsx, Zeile 28 wird definiert, dass wenn der Tipp angezeigt wird, keinen Punkt vergeben wird. Dies wird via "answer === correct && !showHint" geprüft, und da !showHint danach true ergibt

2. Nenne **Datei und Zeile**, in der festgelegt wird, welche Beschriftung der Button unten rechts trägt, sowie den genauen Text auf dem Button. (1.5 Pkt.)

antwort: src/components/QuestionForm.jsx zeile 71, genauer text "Speichern"

**Aufgabe A2 (3 Punkte):** Ein Benutzer ist auf `/questions` und klickt bei einer Frage auf <<Bearbeiten>>. Er ändert den Fragetext, lässt aber das erste Antwortfeld leer und klickt auf <<Speichern>>.

1. Welche Funktion in welcher Datei prüft die Eingaben und welchen Rückgabewert (Objektstruktur) liefert sie für diesen Fall? Nenne **Datei und Zeilennummern**. (1.5 Pkt.)

antwort: src/validateQuestion.js wo in src/components/QuestionForm.jsx auf zeile 17 aufgerufen wird, rückgabe wert ist "errors" wo ein json element mit den verschiedenen feld errors hat

2. Wo im DOM wird die rote Fehlermeldung ausgegeben und welche CSS-Klasse erhält das betroffene Eingabefeld-`<div>`? Nenne **Datei und Zeilennummern**. (1.5 Pkt.)

antwort: src/components/QuestionForm.jsx zeile 63

**Aufgabe A3 (2 Punkte):** Warum verliert ein Benutzer auf `/quiz` seinen aktuellen Spielstand (`score`, `index`), wenn er in der Navigation auf <<Fragen>> klickt und danach wieder zurück auf <<Quiz>> wechselt, während der Login-Status (`isLoggedIn`) erhalten bleibt? Begründe deine Antwort mit Bezug auf den Komponentenbaum (`src/App.jsx` und `src/pages/QuizPage.jsx`).

antwort: da diese im flüchtigem react useState von der QuizPage gespeichert werden, wo gelöscht wird wenn der komponent neu geladen wird wird für score und index. während isLoggenIn im useState von App.jsx gespecihert wird wo höher im Komponenten baum liegt, und dadurch nicht gelöscht wird, bis die komplette seite neu geladen ist.

**Aufgabe A4 (2 Punkte):** In `src/pages/QuestionsPage.jsx` (Zeilen 67-76 und 81-85) werden Buttons nur angezeigt, wenn `isLoggedIn` wahr ist. Warum reicht diese Prüfung allein nicht aus, um unbefugte Benutzer vom Bearbeiten oder Erstellen von Fragen abzuhalten, und welche Datei (inkl. Zeilennummern) übernimmt diesen Schutz zusätzlich?

antwort: dies wird über die LoginPage.jsx auf Zeile 14 validiert. Dort wird es dann an useState in App.jsx weitergegeben wo es als param zu QuestionPage.jsx weitergeleitet.

### Teil B: Fehler im Code der Quiz-App finden (10 Punkte)

In den folgenden Code-Ausschnitten aus der Quiz-App wurden gezielt Fehler eingebaut. Finde **alle** Fehler pro Ausschnitt, erkläre kurz **was genau passiert** (Laufzeitfehler, falsches Verhalten, Warnung) und gib an, **wie der Code korrigiert werden muss**. **Aufgabe B1 (3 Punkte) - Fehlerhafte `QuizPage.jsx`:**

```jsx
 1  function QuizPage() {
 2    const [questions, setQuestions] = useState([]);
 3    const [isLoading, setIsLoading] = useState(true);
 4    const [score, setScore] = useState(0);
 5    const [answered, setAnswered] = useState(0);
 6    const [index, setIndex] = useState(0);
 7
 8    useEffect(() => {
 9      async function loadQuestions() {
10        const response = await fetch(`${API_URL}/questions`);
11        const data = response.json();
12        setQuestions(data);
13        setIsLoading(false);
14      }
15      loadQuestions();
16    });
17
18    if (isLoading) return <p>Laden...</p>;
19
20    const question = questions[index];
21    return (
22      <QuestionCard
23        question={question}
24        number={index + 1}
25        total={questions.length}
26        onAnswer={handleAnswer()}
27        onNext={handleNext}
28      />
29    );
30  }
```

antwort: im useEffect zeile 8 wird nichts validiert bzw isLoading nie auf false gesetzt. in der async function müsste um den fetch ein. fehlender const für error handling, seite wird immer nur loading anzeigen. und useEffect am ende kein paramenter wo definiert was nach dem useEffect passiert `[]`

```javascript
const [error, setError] = useState(null);

useEffect(() => {
  async function loadQuestions() {
    try {
      const response = await fetch(`${API_URL}/questions`);
      if (!response.ok) {
        throw new Error(`Status ${response.status}`);
      }
      const data = await response.json();
      setQuestions(data);
    } catch (err) {
      setError(err.message);
    }
    setIsLoading(false);
  }

  loadQuestions();
}, []);
```

_(Hinweis: Es sind **3 Fehler** in diesem Ausschnitt versteckt.)_ **Aufgabe B2 (3 Punkte) - Fehlerhafte `QuestionForm.jsx` & `NewQuestionsPage.jsx`:**

```jsx
// Ausschnitt aus QuestionForm.jsx
 1  function QuestionForm({ initialQuestion, onSave }) {
 2    const [text, setText] = useState(initialQuestion.text);
 3    const [answers, setAnswers] = useState(initialQuestion.answers);
 4
 5    function handleSubmit(e) {
 6      const newErrors = validateQuestion({ text, answers });
 7      setErrors(newErrors);
 8      if (newErrors.text || newErrors.answers) return;
 9      onSave({ text, answers });
10    }
11
12    return (
13      <form onSubmit={handleSubmit}>
14        <input value={text} />
15        {answers.map((ans, index) => (
16          <input
17            key={index}
18            value={ans}
19            onChange={(e) => {
20              answers[index] = e.target.value;
21              setAnswers(answers);
22            }}
23          />
24        ))}
25        <button type="submit">Speichern</button>
26      </form>
27    );
28  }
```

antwort: fehlender wrapper diff für error anzeige, fehlender error useState wo dann im handleSubmit crashen würde, handleSubmit fehlender e.preventDefault weil sonst seite neu geladen wird

```javascript
 1  function QuestionForm({ initialQuestion, onSave }) {
 2    const [text, setText] = useState(initialQuestion.text);
 3    const [answers, setAnswers] = useState(initialQuestion.answers);
      const [errors, setErrors] = useState(null);
 4
 5    function handleSubmit(e) {
        e.preventDefault()
 6      const newErrors = validateQuestion({ text, answers });
 7      setErrors(newErrors);
 8      if (newErrors.text || newErrors.answers) return;
 9      onSave({ text, answers });
10    }
11
12    return (
13      <form onSubmit={handleSubmit}>
14        <input value={text} />
            <div className={errors ? 'field invalid' : 'field'}>
15        {answers.map((ans, index) => (
16          <input
17            key={index}
18            value={ans}
19            onChange={(e) => {
20              answers[index] = e.target.value;
21              setAnswers(answers);
22            }}
23          />
24        ))}
            </div>
25        <button type="submit">Speichern</button>
26      </form>
27    );
28  }
```

_(Hinweis: Es sind **3 Fehler** in diesem Ausschnitt versteckt.)_ **Aufgabe B3 (2 Punkte) - Fehlerhafte `EditQuestionsPage.jsx`:**

```jsx
 1  function EditQuestionPage() {
 2    const { id } = useParams();
 3    const [question, setQuestion] = useState(null);
 4    const [isLoading, setIsLoading] = useState(true);
 5    const navigate = useNavigate();
 6
 7    useEffect(() => {
 8      async function loadQuestion() {
 9        const response = await fetch(`${API_URL}/questions/${id}`);
10        const data = await response.json();
11        setQuestion(data);
12        setIsLoading(false);
13      }
14      loadQuestion();
15    }, []);
16
17    async function handleSave(updatedQuestion) {
18      await fetch(`${API_URL}/questions`, {
19        method: 'POST',
20        headers: { 'Content-Type': 'application/json' },
21        body: JSON.stringify(updatedQuestion),
22      });
23      navigate('questions');
24    }
25    // ...
26  }
```

antowrt: fehlendes / bei navigate(), fehlender try catch block in handleSave (wird einfach weitergeleitet auch wenn es einen error gab), fehlender try catch block in useeffect

```jsx
 1  function EditQuestionPage() {
 2    const { id } = useParams();
 3    const [question, setQuestion] = useState(null);
 4    const [isLoading, setIsLoading] = useState(true);
 5    const navigate = useNavigate();
 6
       useEffect(() => {
           async function loadQuestions() {
             try {
               const response = await fetch(`${API_URL}/questions`);
               if (!response.ok) {
                 throw new Error(`Status ${response.status}`);
               }
               const data = await response.json();
               setQuestions(data);
             } catch (err) {
               setError(err.message);
             }
             setIsLoading(false);
           }

           loadQuestions();
       }, [])
16
17    async function handleSave(updatedQuestion) {
        try {
18      await fetch(`${API_URL}/questions`, {
19        method: 'POST',
20        headers: { 'Content-Type': 'application/json' },
21        body: JSON.stringify(updatedQuestion),
22      });
23      navigate('/questions');
        } catch(e) {
            window.alert("Frage konnte nicht gespeichert werden: {$e.message}")
        }
24    }
25    // ...
26  }
```

_(Hinweis: Es sind **3 Fehler** in diesem Ausschnitt versteckt - finde mindestens 2 für volle Punktzahl, 3 für Bonussicherheit.)_ **Aufgabe B4 (2 Punkte) - Fehlerhafte `RequireLogin.jsx` & `App.jsx`:**

```jsx
// App.jsx
<Route element={<RequireLogin isLoggedIn={isLoggedIn} />}>
  <Route path="/questions/new" element={<NewQuestionPage />} />
</Route>;
// RequireLogin.jsx
function RequireLogin(loggedIn) {
  if (loggedIn) {
    return <Navigate to="/login" replace />;
  }
  return Outlet;
}
```

antwort: fehlendes `!` bei if (loggedIn), in app.jsx isLoggedIn als param für RequireLogin ist falsch, muss loggedIn sein, fehlende { } in params in RequireLogin.jsx

```jsx
// App.jsx
<Route element={<RequireLogin loggedIn={isLoggedIn} />}>
  <Route path="/questions/new" element={<NewQuestionPage />} />
</Route>;
// RequireLogin.jsx
function RequireLogin({ loggedIn }) {
  if (!loggedIn) {
    return <Navigate to="/login" replace />;
  }
  return Outlet;
}
```

_(Hinweis: Es sind **3 Fehler** in `RequireLogin.jsx` versteckt.)_

### Teil C: Neue Anforderungen in der Quiz-App planen (10 Punkte)

**Aufgabe C1 (4 Punkte) - Kategorie-Filter auf `QuestionsPage.jsx`:** Auf der Seite `/questions` (`src/pages/QuestionsPage.jsx`) soll oberhalb der Fragenliste ein Dropdown-Menü (`<select>`) eingebaut werden, mit dem Benutzer die angezeigten Fragen nach Kategorie filtern können (`"Alle"`, `"Technik"`, `"Sport"`, `"Geografie"`). Beschreibe genau:

1. Welchen neuen `useState` du in `QuestionsPage.jsx` anlegst und welchen Startwert er hat. const [filter, setFilter] = useState("Alle");

2. Wie du die angezeigte Liste ohne zusätzlichen `useState` und ohne mutieren des `questions`-Arrays berechnest (inkl. Umgang mit `"Alle"`). beim mappen mit filter useState angleichen, wenn alle dann wird nichts gefiltert, sonst question.category === filter, ansonsten wird es nicht populated

3. Wo in `QuestionsPage.jsx` (zwischen welchen bestehenden Zeilen) das `<select>`-Element und die gefilterte Liste eingebaut werden. zwischen zeile 57 und 59 (auf zeile 58) das select element, auf zeile 60 map.filter(question.category === filter).map(...)

**Aufgabe C2 (3 Punkte) - Joker-Funktion (<<50:50>>) in `QuestionCard.jsx`:** In `src/components/QuestionCard.jsx` soll zusätzlich zum Button <<Tipp zeigen>> ein Button <<50:50 Joker>> eingebaut werden. Beim Klick darauf sollen zwei falsche Antworten ausgeblendet (oder deaktiviert) werden.

1. Welchen State fügst du in `QuestionCard.jsx` hinzu und warum wird dieser beim Wechsel zur nächsten Frage automatisch zurückgesetzt (verweise auf `QuizPage.jsx` inkl. Zeilennummer)? const [joker, setJoker] = useState(false);

2. Welche bestehende Funktion in `QuestionCard.jsx` (Zeilennummern nennen) musst du anpassen, damit die zwei eliminierten Antworten als `disabled` markiert werden? zeile 42 bis 54 anpassen. bzw in classFor() auf zeile 19 ein neuen branch für disabled einbauen

**Aufgabe C3 (3 Punkte) - Anzahl falscher Antworten und Erfolgsquote in `QuizResult.jsx`:** In `src/components/QuizResult.jsx` sollen neu neben den richtigen und falschen Antworten auch die Erfolgsquote in Prozent (z.B. `67 %`) angezeigt werden.

1. Warum wird für die Erfolgsquote **kein** neuer `useState` in `QuizPage.jsx` oder `QuizResult.jsx` benötigt? man brauch keinen state, da man die Erfolgsquote bereits mit den vorhandenen states `score` und `total` die quote direkt berechnen kann

2. Wie lautet die Berechnung in JavaScript (inkl. Schutz vor Division durch `0`, falls `total === 0`) und an welcher Stelle in `QuizResult.jsx` (Zeilennummern) fügst du die Ausgabe ein? const erfolgsQuote = total > 0 ? Math.round((score / total) \* 100) : 0;

### Teil D: Fragen zu deinem eigenen Projekt <<SecureMessenger>> (10 Punkte)

Beantworte diese Fragen **aus dem Kopf** (deine Antworten werden mit deinem abgegebenen Repository `HardBoss07/m294-projektarbeit` und deiner Dokumentation verglichen). **Aufgabe D1 (3 Punkte) - Komponentenbaum & State-Lifting:**

1. Nenne die genaue Dateibezeichnung der Hauptkomponente, die alle API-Collections (`users`, `chats`, `messages`) sowie den flüchtigen Login-Zustand (`currentUser`) verwaltet, und erkläre, wie diese drei Endpunkte beim Start der App geladen werden.

antwort: src/App.jsx, bei pageload wird via useeffect die daten von der datenbank geholt und dann users, chats und messages gesetzt von der payload vom useeffect. da am anfang noch niemand angemeldet ist, bleibt currentUser "null" bis später dann jemand sich anmeldet. der useeffect wird ausgeführt sobald die seite geladent wird.

2. Nenne zwei lokale UI-States, die **nicht** in der Hauptkomponente liegen, sondern direkt in `MessengerPage.jsx` verwaltet werden, und erkläre kurz, wofür sie zuständig sind. Authehtifizierte Sitzung oder Gastmodus Persönlicher Messenger oder Gastmodus

**Aufgabe D2 (3 Punkte) - Datenmodell & Kaskadierendes Löschen:**

1. Nenne die drei Collections in deiner `db.json` und liste für die Collection `messages` alle fünf Felder mit je einem Beispielwert auf. users, chats, messages messages { id: "userid1", chatId: "chatid1", senderId: "userid2", text: "dies ist ein text", timestamp: "14:10", }
2. `json-server` löscht verknüpfte Datensätze nicht automatisch mit. Beschreibe Schritt für Schritt, was in deiner Funktion `handleDeleteUser` passiert, wenn ein Admin ein Benutzerkonto löscht. es werden alle chats userChatIds und affectedMessages herausgefiltert, danach wird ein DELETE request für all diese felder einzeln geschickt und falls irgendwas falsch läuft bekommt der admin eine fehlermeldung. falls z.b. nicht alle chats, aber alle nachrichten gelöscht werden weil es beim alle chats einen fehler gab, dann wird der admin damit benachrichtigt, jedoch gibt es keine atomare "transaktion" wie es bei anderen dbms bekannt ist bzw bei einem richtigen sql server

**Aufgabe D3 (2 Punkte) - Routenabsicherung & Rollenmodell:**

1. Welche vier definierten Routen (plus 404-Route) existieren in deiner App und welche Seitenkomponenten werden jeweils gerendert? /admin /login /chats 404 route

bei allen werden die navbar und footer gerendert

2. Wie unterscheidet deine Komponente `ProtectedRoute.jsx` (über ihre Props) zwischen der Absicherung von `/chats` (für alle eingeloggten Benutzer) und `/admin` (nur für Administratoren)? es wird zuerst überprüft ob es ein eingeloggter user hat via "currenUser?" und dann geprüft ob die rolle "admin" ist, gesamtes statement ist "currentUser?.role === "admin" während bei den normalen seiten nur überorüft wird, ob currentUser nicht null ist via "Boolean(currentUser)"

**Aufgabe D4 (2 Punkte) - Gastmodus & Maskierung:** Was sieht ein nicht angemeldeter Gast auf der Startseite `/`? Nenne die konkrete Komponente und die Hilfsfunktion, die für die Unkenntlichmachung von Absender und Nachrichtentext verantwortlich ist, und erkläre, was beim Neuladen der Seite (`F5`) mit einer bestehenden Benutzersitzung passiert.
