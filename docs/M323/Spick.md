### Spalte 1: Kästchen 1-18 (Zeilen Z01-Z40) - Theorie, Begriffe, Listen-Grafik & `Optional`

```text
Z01 | 1. IMPERATIV vs. DEKLARATIV (FP)
Z02 | Imp (WIE): for/State-Mutation (x++)
Z03 | FP (WAS): filter->map->reduce, 0 State
Z04 | +FP: Thread-safe, testbar, weniger Bugs
Z05 | -FP: Mehr RAM/GC, Rekursion->StackOvfl
Z06 | 2. KERNBEGRIFFE (HANOK & Kap. 3)
Z07 | Pure Fn: Gl.Input->gl.Output, 0 SideEff
Z08 |  (keine Mutation, kein I/O, 0 Exception)
Z09 | Ref.Transp: Ausdruck jederzeit durch
Z10 |  seinen Wert ersetzbar (Ersetzungspr.)
Z11 | Immutable: final, String, List.of(),
Z12 |  Pair<A,B> -> Änderung = neues Objekt
Z13 | Lambda: Anonyme Fn (a,b) -> a + b
Z14 | Closure: Nutzt äussere Var. (muss
Z15 |  final / effectively final sein!)
Z16 | Callback: Fn als Param (forEach(fn))
Z17 | Functor: Container+map (Stream,Opt.)
Z18 | HOF: Nimmt/gibt Fn (filter,map,memo)
Z19 | Memoization: Cache Map<T,R> (PureFn)
Z20 | Builder: Schrittw.Aufbau (FList.Bld)
Z21 | Rekursion: Statt Loop; Java 0 TCO ->
Z22 |  StackOverflow-Gefahr bei tiefem Call
Z23 | 3. GRAFIK: LISTEN IM SPEICHER
Z24 | ArrayList<E> (dyn. Array, mutierbar):
Z25 |  [ A | B | C | D ] Get O(1), Ins O(n)
Z26 | LinkedList<E> (DOUBLY linked, mut.):
Z27 |  null<-[p|A|n]<->[p|B|n]->null O(1)End
Z28 | FList<E> (Kap.3: SINGLY linked, immut.):
Z29 |  l1: [B|*]->[C|*]->[Nil] (unveränd.!)
Z30 |  l2 = l1.add("A"):
Z31 |  [A|*]-+ (zeigt auf B -> Structural
Z32 |  Sharing: l1 bleibt 100% erhalten!)
Z33 | 4. PAIR, TUPLE, OPTIONAL & JUNIT
Z34 | Pair<A,B>: Pair.of(w,r) -> .fst / .snd
Z35 | Tuple3<A,B,C>: Tuple3.of(..) -> .v1..v3
Z36 | Optional.empty() | Optional.of(val)
Z37 | Optional.ofNullable(map.get(k)) //safe
Z38 | .isPresent() | .isEmpty() | .get()(!)
Z39 | .orElse(def) | .orElseGet(()->def)
Z40 | .ifPresent(Cons) | .map(Fn) | @Test

```

---

### Spalte 2: Kästchen 19-36 (Zeilen Z01-Z40) - `@FunctionalInterface`, Matrix & Lambda-Stufen

```text
Z01 | 5. @FunctionalInterface (SAM) & ::
Z02 | │ @FunctionalInterface //Prüf-Anno  │
Z03 | │ interface Calc {                  │
Z04 | │   int op(int a, int b); //1x SAM  │
Z05 | │   default void log() {} //erlaubt │
Z06 | │   static int z() { return 0; }    │
Z07 | │ }                                 │
Z08 | Regel: Genau 1 abstrakte Methode!
Z09 | :: Ref: Klasse::stat | obj::inst |
Z10 |  Klasse::inst (Book::getTitle)|::new
Z11 | 6. java.util.function MATRIX
Z12 | Function<T,R>    │ T->R   │ apply(t)
Z13 | Predicate<T>     │ T->bl  │ test(t)
Z14 | Consumer<T>      │ T->vd  │ accept(t)
Z15 | Supplier<T>      │ ()->T  │ get()
Z16 | BiFunction<T,U,R>│ T,U->R │ apply(t,u)
Z17 | BiPredicate<T,U> │ T,U->bl│ test(t,u)
Z18 | BiConsumer<T,U>  │ T,U->vd│ accept(t,u)
Z19 | UnaryOperator<T> │ T->T   │ apply(t)
Z20 | BinaryOperator<T>│ T,T->T │ apply(a,b)
Z21 | ToIntFunction<T> │ T->int │ applyAsInt
Z22 | Comparator<T>    │ T,T->i │ compare(a,b)
Z23 | Chain: p1.and(p2).negate() | andThen
Z24 | 7. CODE: 3 STUFEN CONSUMER (SQ01C)
Z25 | │ // 1. Anonyme innere Klasse       │
Z26 | │ Consumer<Buch> c = new Consumer<> │
Z27 | │ (){@Override public void accept(  │
Z28 | │  Buch b){sout(b.getTitel());}};   │
Z29 | │ // 2. Consumer-Lambda-Objekt      │
Z30 | │ Consumer<Buch> c2=b->sout(b);     │
Z31 | │ // 3. Inline-Lambda & :: Ref      │
Z32 | │ list.forEach(b->sout(b.getTitel)) │
Z33 | │ list.forEach(System.out::println) │
Z34 | 8. CODE: WEITERE INTERFACES
Z35 | │ BiFunction<Double,Int,Double> tot=│
Z36 | │  (p, q) -> p * q; tot.apply(14,3);│
Z37 | │ BiPredicate<Str,Dbl> ok=(k,max)-> │
Z38 | │  map.getOrDefault(k,0.0) <= max;  │
Z39 | │ UnaryOperator<Dbl> vat=p->p*1.081;│
Z40 | │ map.forEach((k,v)->sout(k+":"+v));│

```

---

### Spalte 3: Kästchen 37-53 (Zeilen Z01-Z40) - Stream-Pipeline, Code-Examples & Bug-Check

```text
Z01 | 9. GRAFIK: STREAM PIPELINE
Z02 | [Datenquelle: List / Array]
Z03 |  │ list.stream()│Arrays.stream(a)
Z04 |  ▼ INTERMEDIATE (Lazy Evaluation):
Z05 | [Stream<T>] .filter(Predicate)
Z06 |  │ .map(Fn) .sorted(Comp) .distinct
Z07 |  ▼ .mapToInt(ToIntFn) / .boxed()
Z08 | [IntStream] TERMINAL (löst aus!):
Z09 |  ├─>.count()->long │ .sum()->int
Z10 |  ├─>.min/.max/.average()->Optional*
Z11 |  └─>.collect(Collectors.toList())
Z12 | 10. CODE: STREAMS (SQ01B & SQ02A)
Z13 | │ // Array -> Stream (prim & Obj) │
Z14 | │ int[] a = {1,2,3,4};            │
Z15 | │ int s=Arrays.stream(a)          │
Z16 | │  .filter(n->n%2==0).sum();       │
Z17 | │ Stream.of(strArr).toList();     │
Z18 | │ // Range & Boxing (SQ01B)       │
Z19 | │ List<Integer> d3 = IntStream    │
Z20 | │  .range(0,101) //0..100 (exkl!) │
Z21 | │  .boxed()      //int -> Integer │
Z22 | │  .filter(n->n%3==0)             │
Z23 | │  .collect(Collectors.toList()); │
Z24 | │ // Objekte & Optional (SQ02A)     │
Z25 | │ double avg = books.stream()     │
Z26 | │  .filter(b->b.getYear()>2000)   │
Z27 | │  .mapToInt(Book::getSold)       │
Z28 | │  .average().orElse(0.0); //Opt! │
Z29 | │ books.stream().max(Comparator   │
Z30 | │  .comparingInt(Book::getSold))  │
Z31 | │  .ifPresent(b->sout(b.getTitle))│
Z32 | │ // Reduce (0 Startwert->Optional│
Z33 | │ Optional<Book> mn=books.stream()│
Z34 | │  .reduce((a,b)->a.sold<b.sold?a:b│
Z35 | 11. TOP-8 CODE-FEHLER (BUG-CHECK)
Z36 | 1.min/max/avg=Optional!(.orElse)
Z37 | 2.sum/avg ohne mapToInt
Z38 | 3.IntStream.collect ohne .boxed()
Z39 | 4.0 TermOp(lazy) 5.2xStream(Err)
Z40 | 6.x++ 7.forEach-Mut 8.!=1 SAM

```

---

### Fussnoten & Definitionen (Nachschlagewerk - nicht fürs Blatt)

**A. Paradigma & Kernbegriffe (HANOK & Kapitel 3)**

- **Imperativ vs. Deklarativ (FP):** Imperative Programmierung beschreibt schrittweise das **Wie** (Schleifen, veränderliche Variablen, Zustandsmutationen). Deklarative / funktionale Programmierung beschreibt das **Was** durch Verketten von Ausdrücken ohne veränderlichen Zustand.
- **Pure Function (Reine Funktion):** Berechnet ihr Ergebnis ausschliesslich aus den übergebenen Parametern und hat keinerlei Seiteneffekte (keine Mutation von Eingabeparametern oder äusserem Zustand, keine Ein-/Ausgabe auf Konsole/Datei, kein Werfen von Exceptions). Gleiche Argumente liefern immer exakt denselben Rückgabewert.
- **Referentielle Transparenz & Ersetzungsprinzip:** Ein Ausdruck ist referentiell transparent, wenn er im gesamten Programm jederzeit durch seinen ausgewerteten Ergebniswert ersetzt werden kann, ohne das Programmverhalten zu verändern. Dies ermöglicht Parallelisierung, Lazy Evaluation, Memoization und isoliertes Testen.
- **Immutable Data:** Einmal erzeugte Objekte sind nicht mehr veränderbar (`final`-Felder, `String`, `List.of(...)`, `Pair`, `FList`). Jede Änderung erzeugt eine neue Objektinstanz, während das Original unverändert bleibt.
- **Lambda-Expression:** Eine anonyme Funktion ohne eigenen Namen (`(Parameter) -> Ausdruck`), die als Wert übergeben oder einem funktionalen Interface zugewiesen wird.
- **Closure:** Ein Lambda-Ausdruck (oder eine anonyme Klasse), der auf freie Variablen aus dem umgebenden Scope zugreift und diese einschliesst. In Java müssen solche lokalen Variablen `final` oder _effectively final_ (nach Initialisierung unverändert) sein.
- **Callback:** Eine Funktion, die als Argument an eine andere Methode übergeben wird, damit diese sie zu einem definierten Zeitpunkt (z.B. pro Element in `forEach`) aufruft.
- **Higher-Order Function (HOF):** Eine Funktion, die mindestens eine Funktion als Parameter entgegennimmt (z.B. `filter`, `map`, `forEach`) oder eine neue Funktion zurückgibt (z.B. `memoize`).
- **Functor:** Ein generischer Container- oder Kontexttyp (wie `Stream<T>` oder `Optional<T>`), der mit `map` eine Transformation auf den enthaltenen Wert anwendet, ohne die Container-Struktur selbst aufzulösen.
- **Memoization:** Caching-Technik für reine Funktionen, bei der bereits berechnete Ergebniswerte in einer `Map<T, R>` abgelegt werden, um wiederholte teure Berechnungen für identische Inputs zu vermeiden.
- **Builder-Pattern:** Entwurfsmuster zum schrittweisen Aufbau unveränderlicher Objekte über ein veränderliches Hilfsobjekt (`FList.Builder`), bevor `.build()` das fertige, unveränderliche Zielobjekt liefert.
- **Rekursion & fehlende Tail-Call Optimization (TCO):** In rein-funktionalen Sprachen ersetzen rekursive Selbstaufrufe Schleifen. Da die JVM keine automatische Endrekursionsoptimierung (TCO) durchführt, legt jeder Aufruf einen neuen Stack-Frame an, was bei tiefen Aufrufen zu einem `StackOverflowError` führt.

**B. Datenstrukturen, `Optional` & JUnit**

- **`ArrayList<E>` vs. `LinkedList<E>` vs. `FList<E>`:** `ArrayList<E>` basiert intern auf einem veränderlichen Array (Indexzugriff $O(1)$, Einfügen in der Mitte $O(n)$). `java.util.LinkedList<E>` ist eine **doppelt verkettete Liste** (_Doubly Linked List_) mit `prev`- und `next`-Zeigern pro Knoten und ist mutierbar. `FList<E>` aus Kapitel 3 ist eine **einfach verkettete, unveränderliche Liste** (_Singly Linked, Immutable_) aus `Cons(head, tail)` und `Nil`, bei der `add(x)` den bestehenden Rest wiederverwendet (_Structural Sharing_).
- **`Pair<A, B>` & `Tuple3<A, B, C>`:** Generische, unveränderliche Container mit `final`-Feldern (`fst`/`snd` bzw. `v1`/`v2`/`v3`), um aus reinen Funktionen mehrere Werte gleichzeitig zurückzugeben.
- **`Optional<T>`:** Behältertyp für einen optional vorhandenen Wert (`Optional.of(val)`) oder das ausdrückliche Fehlen eines Wertes (`Optional.empty()`), um `NullPointerException` und Exceptions als Seiteneffekte zu vermeiden. `Optional.ofNullable(x)` fängt `null` sicher ab; `.orElse(def)` und `.orElseGet(Supplier)` liefern Ersatzwerte.

**C. Functional Interfaces, Methodenreferenzen & Top-8 Prüfungsfehler**

- **`@FunctionalInterface` (SAM):** Ein Interface mit **genau einer abstrakten Methode** (_Single Abstract Method_); zusätzliche `default`- und `static`-Methoden sind erlaubt.
- **Methodenreferenzen (`::`):** Kurzform für Lambdas, die nur eine bestehende Methode delegieren: `Klasse::statischeMethode`, `objekt::instanzMethode`, `Klasse::instanzMethode` (z.B. `Book::getTitle`) sowie `Klasse::new`.
- **Detailerklärung der Top-8 Code-Fehler:**

1. **`Optional` nicht ausgepackt:** `.min()`, `.max()` und `.average()` liefern `OptionalInt`, `OptionalDouble` oder `Optional<T>` - direkte Zuweisung an `int`/`double` ohne `.orElse(...)` oder `.ifPresent(...)` schlägt beim Kompilieren fehl.
2. **`.sum()` / `.average()` auf `Stream<T>`:** Objekt-Streams kennen keine Summen- oder Durchschnittsrechnung; vorher ist `.mapToInt(...)` nötig.
3. **`.collect(Collectors.toList())` direkt auf `IntStream`:** Primitive Streams benötigen vorher `.boxed()`, um in einen `Stream<Integer>` konvertiert zu werden.
4. **Fehlende Terminal-Operation:** Wegen _Lazy Evaluation_ wird eine Pipeline ohne Terminal-Operation (`collect`, `forEach`, `sum`, `count`, `reduce`) gar nicht ausgeführt.
5. **Mehrfache Stream-Nutzung:** Ein Stream kann nur einmal konsumiert werden; ein zweiter Aufruf wirft eine `IllegalStateException`.
6. **Mutation äusserer Variablen (`x++`):** Lokale Variablen ausserhalb des Lambdas müssen _effectively final_ bleiben (sonst Compile-Fehler).
7. **Mutation während `forEach`:** Das Ändern einer Collection während `forEach` (z.B. `map.put(...)`) ist unrein und kann zu einer `ConcurrentModificationException` führen.
8. **Ungültiges `@FunctionalInterface`:** Weniger als 1 oder mehr als 1 abstrakte Methode führt zu einem Compile-Fehler.
