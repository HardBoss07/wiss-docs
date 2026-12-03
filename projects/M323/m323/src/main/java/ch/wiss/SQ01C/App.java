package ch.wiss.SQ01C;

import java.util.ArrayList;
import java.util.List;
import java.util.function.Consumer;

public class App {

    public static void main(String[] args) {
        List<Buch> buecher = new ArrayList<>();
        buecher.add(new Buch("Robert C. Martin", "Clean Code", 464));
        buecher.add(new Buch("Andrew Hunt", "The Pragmatic Programmer", 352));
        buecher.add(new Buch("Joshua Bloch", "Effective Java", 416));
        buecher.add(new Buch("Erich Gamma", "Design Patterns", 395));
        buecher.add(new Buch("Martin Kleppmann", "Designing Data-Intensive Applications", 616));

        System.out.println("=== 1. Nur Titel (Consumer Interface) ===");
        Consumer<Buch> printTitel = new Consumer<Buch>() {
            @Override
            public void accept(Buch buch) {
                System.out.println(buch.getTitel());
            }
        };
        buecher.forEach(printTitel);

        System.out.println("\n=== 2. Titel und Author (Consumer-Lambda Objekt) ===");
        Consumer<Buch> printTitelUndAuthor = (buch) -> System.out.println(buch.getTitel() + " - " + buch.getAuthor());
        buecher.forEach(printTitelUndAuthor);

        System.out.println("\n=== 3. Titel, Author und Seitenzahl (Direkter Lambda Ausdruck) ===");
        buecher.forEach((buch) -> {
            System.out.println(buch.getTitel() + " - " + buch.getAuthor() + " (" + buch.getSeitenzahl() + " Seiten)");
        });
    }
}
